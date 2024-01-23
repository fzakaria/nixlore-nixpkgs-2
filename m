From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: Allow running multiple netbird networks in parallel
Date: Tue, 23 Jan 2024 17:04:06 +0000
Message-ID: <246055.rc1463637832@nixpkgs.nixlore.dev>
In-Reply-To: <246055.patch.c2d822e6b02a@nixpkgs.nixlore.dev>
References: <246055@nixpkgs.nixlore.dev> <246055.patch.c2d822e6b02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246055#discussion_r1463637832
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,60 +1,169 @@
> [...]
>    kernel = config.boot.kernelPackages;
> -  interfaceName = "wt0";
> -in {
> +
> +  cfg = config.services.netbird;
> +in
> +{
>    meta.maintainers = with maintainers; [ misuzu ];

```suggestion
  meta.maintainers = with maintainers; [ misuzu thubrecht ];
```
