From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.git: 3.3.0 -> 3.3.2; decompress: 1.2.0 -> 1.3.0; duff: 0.3 -> 0.4; and related updates
Date: Tue, 16 Mar 2021 08:19:53 +0000
Message-ID: <116486.rc594946384@nixpkgs.nixlore.dev>
In-Reply-To: <116486.patch.07ad8c74455a@nixpkgs.nixlore.dev>
References: <116486@nixpkgs.nixlore.dev> <116486.patch.07ad8c74455a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116486#discussion_r594946384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/git/unix.nix b/pkgs/development/ocaml-modules/git/unix.nix
> @@ -15,14 +15,6 @@ buildDunePackage {
>  
>    useDune2 = true;
>  
> -  patches = [
> -    # https://github.com/mirage/ocaml-git/pull/472
> -    (fetchpatch {

Please remove fetchpatch from inputs.
