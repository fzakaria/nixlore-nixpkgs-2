From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.17 -> 0.21
Date: Sat, 10 Sep 2022 05:01:09 +0000
Message-ID: <183907.rc967593453@nixpkgs.nixlore.dev>
In-Reply-To: <183907.rc962345420@nixpkgs.nixlore.dev>
References: <183907@nixpkgs.nixlore.dev> <183907.rc962345420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183907#discussion_r967593453
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -85,19 +85,6 @@ stdenv.mkDerivation rec {
>  
>    mesonFlags = [ "-Dsystemd=true" "-Dcompositor=${phoc}/bin/phoc" ];
>  
> -  patches = [
> -    # build: Adjust to polkit version changes
> -    (fetchpatch {

Done.
