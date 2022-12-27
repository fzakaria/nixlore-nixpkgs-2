From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptime-kuma: fix link
Date: Tue, 27 Dec 2022 05:17:36 +0000
Message-ID: <207875.rc1057445786@nixpkgs.nixlore.dev>
In-Reply-To: <207875.patch.de1b8b9c0f7f@nixpkgs.nixlore.dev>
References: <207875@nixpkgs.nixlore.dev> <207875.patch.de1b8b9c0f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207875#discussion_r1057445786
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -28,7 +28,7 @@ in
>          };
>          description = lib.mdDoc ''
>            Additional configuration for Uptime Kuma, see
> -          <https://github.com/louislam/uptime-kuma/wiki/Environment-Variables">
> +          [](https://github.com/louislam/uptime-kuma/wiki/Environment-Variables)

```suggestion
          <https://github.com/louislam/uptime-kuma/wiki/Environment-Variables>
```
