From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dump_syms: init at unstable-2022-05-05; buildMozillaMach: create buildsymbols
Date: Fri, 13 May 2022 19:33:25 +0000
Message-ID: <172710.rc872719921@nixpkgs.nixlore.dev>
In-Reply-To: <172710.patch.a179998a0609@nixpkgs.nixlore.dev>
References: <172710@nixpkgs.nixlore.dev> <172710.patch.a179998a0609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172710#discussion_r872719921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -168,6 +169,11 @@ buildStdenv.mkDerivation ({
>  
>    inherit src unpackPhase meta;
>  
> +  outputs = [
> +    "out"
> +    "symbols"

My thought here was `symbols` as in symbols.mozilla.org?
