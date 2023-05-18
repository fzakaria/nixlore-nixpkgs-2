From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add updateScript to various packages
Date: Thu, 18 May 2023 20:24:46 +0000
Message-ID: <231747.rc1198270514@nixpkgs.nixlore.dev>
In-Reply-To: <231747.patch.c54e256d2cbf@nixpkgs.nixlore.dev>
References: <231747@nixpkgs.nixlore.dev> <231747.patch.c54e256d2cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231747#discussion_r1198270514
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -42,6 +42,17 @@
> [...]
> +, writeShellScript
> +, coreutils
> +, curl
> +, gnugrep
> +, gnused
> +, gnupg
> +, nix
> +, common-updater-scripts

Maybe I overlook something, but now that you use `callPackage`, are these still needed?

```suggestion
```
