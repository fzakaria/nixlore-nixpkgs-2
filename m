From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvme-cli: 1.13 -> 1.14 and remove myself as maintainer
Date: Wed, 21 Apr 2021 22:05:50 +0000
Message-ID: <120088.rc617919134@nixpkgs.nixlore.dev>
In-Reply-To: <120088.patch.5cbd461845b6@nixpkgs.nixlore.dev>
References: <120088@nixpkgs.nixlore.dev> <120088.patch.5cbd461845b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120088#discussion_r617919134
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvme-cli/default.nix b/pkgs/os-specific/linux/nvme-cli/default.nix
> @@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
>      '';
>      license = licenses.gpl2Plus;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ primeos tavyc ];
> +    maintainers = with maintainers; [ tavyc ];

Not that I use the tool a lot, but I now some stuff about NVME:

```suggestion
    maintainers = with maintainers; [ mic92 ];
```
