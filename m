From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: init at 0.5.4
Date: Wed, 08 Nov 2023 20:35:55 +0000
Message-ID: <243312.rc1387171813@nixpkgs.nixlore.dev>
In-Reply-To: <243312.r1721227821@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev> <243312.r1721227821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312#discussion_r1387171813
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pineflash/default.nix b/pkgs/tools/misc/pineflash/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  pname = "pineflash";
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Spagett1";
> +    repo = "PineFlash";
> +    rev = version;
> +    hash = "sha256-99gmwhdVGYomX0g0W3BHoNbSdThVDZrjor3Z8PxHi6s=";

```suggestion
    hash = "sha256-n+Qp0fezknIWeG7XYzIA/H27QlSt04TlR2TIlXS6UKY=";
```
