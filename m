From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: drop upstreamed patch (fails to apply)
Date: Sat, 30 Oct 2021 17:17:10 +0000
Message-ID: <143809.rc739677888@nixpkgs.nixlore.dev>
In-Reply-To: <143809.rc739658643@nixpkgs.nixlore.dev>
References: <143809@nixpkgs.nixlore.dev> <143809.rc739658643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143809#discussion_r739677888
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
> @@ -25,14 +25,6 @@ buildPythonPackage rec {
>      sha256 = "sha256-1zqs3YRVtm5DwewETLtRg5XhMJPJsMi0QLfeGirOURs=";
>    };
>  
> -  patches = [
> -    # fix test_inject_space
> -    (fetchpatch {

Oh, good catch! Always get it missed. Updated.
