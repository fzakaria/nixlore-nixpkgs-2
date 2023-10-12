From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xssstate: refactor drv and add `meta.mainProgram`
Date: Thu, 12 Oct 2023 15:12:49 +0000
Message-ID: <259473.rc1356979187@nixpkgs.nixlore.dev>
In-Reply-To: <259473.patch.119714f57871@nixpkgs.nixlore.dev>
References: <259473@nixpkgs.nixlore.dev> <259473.patch.119714f57871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259473#discussion_r1356979187
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xssstate/default.nix b/pkgs/tools/X11/xssstate/default.nix
> @@ -4,29 +4,33 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "xssstate";
>    #
>    # Use the date of the last commit, since there were bug fixes after the 1.1
>    # release.
>    #
> -  version = "unstable-2022-09-24";
> +  version = "1.1-unstable-2022-09-24";

```suggestion
  version = "unstable-2022-09-24";
```
If you need 1.1 in the version information, please add it to installFlags.
