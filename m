From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: 2.51.3 -> 2.51.4
Date: Sun, 17 Oct 2021 15:19:26 +0000
Message-ID: <141069.rc730431824@nixpkgs.nixlore.dev>
In-Reply-To: <141069.rc727624829@nixpkgs.nixlore.dev>
References: <141069@nixpkgs.nixlore.dev> <141069.rc727624829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141069#discussion_r730431824
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
> @@ -15,29 +15,19 @@
> [...]
>    nativeBuildInputs = [ makeWrapper ]
>      ++ lib.optional enableX11 copyDesktopItems;
>    buildInputs = [ ocamlPackages.ocaml ncurses ];
>  
> -  patches = [
> -    # Patch to fix build with ocaml 4.12. Remove in 2.51.4
> -    # https://github.com/bcpierce00/unison/pull/481
> -    (fetchpatch {

Done, thanks!
