From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dialog: 1.3-20220728 -> 1.3-20230209
Date: Tue, 11 Jul 2023 13:32:02 +0000
Message-ID: <242580.rc1259745040@nixpkgs.nixlore.dev>
In-Reply-To: <242580.patch.34ebf5da8f0e@nixpkgs.nixlore.dev>
References: <242580@nixpkgs.nixlore.dev> <242580.patch.34ebf5da8f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242580#discussion_r1259745040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dialog/default.nix b/pkgs/tools/misc/dialog/default.nix
> @@ -3,25 +3,26 @@
> [...]
> +    url = "https://invisible-island.net/archives/dialog/dialog-${finalAttrs.version}.tgz";
> +    hash = "sha256-DCYoIwUmS+IhfzNfN5j0ix3OPPEsWgdr8jHK33em1qg=";
>    };
>  
>    buildInputs = [
>      ncurses
> +  ] ++ lib.optionals withLibrary [
> +    libtool

That goes to nativeBuildinputs
