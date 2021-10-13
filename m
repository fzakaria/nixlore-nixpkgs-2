From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: 2.51.3 -> 2.51.4
Date: Wed, 13 Oct 2021 01:16:00 +0000
Message-ID: <141069.rc727624829@nixpkgs.nixlore.dev>
In-Reply-To: <141069.patch.cdc00b198c7a@nixpkgs.nixlore.dev>
References: <141069@nixpkgs.nixlore.dev> <141069.patch.cdc00b198c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141069#discussion_r727624829
X-GitHub-Login: bobby285271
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

Will be nice to remove `fetchpatch` from input (in line 10).
