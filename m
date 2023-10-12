From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xssstate: refactor drv and add `meta.mainProgram`
Date: Thu, 12 Oct 2023 15:19:51 +0000
Message-ID: <259473.rc1356988754@nixpkgs.nixlore.dev>
In-Reply-To: <259473.rc1356979187@nixpkgs.nixlore.dev>
References: <259473@nixpkgs.nixlore.dev> <259473.rc1356979187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259473#discussion_r1356988754
X-GitHub-Login: emilylange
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

No, `1.1-unstable-2022-09-24` is perfectly valid.
See [`pkgs/README.md#package-naming`](https://github.com/NixOS/nixpkgs/blob/cd3c88ad04b4fc98112dee77aa6eb356aa8419a5/pkgs/README.md#package-naming) @natsukium^
