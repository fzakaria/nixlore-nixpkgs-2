From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyjwt: revert approach to conditionally disable test in override; home-assistant: fix build
Date: Mon, 10 May 2021 15:57:19 +0000
Message-ID: <122461.rc629480560@nixpkgs.nixlore.dev>
In-Reply-To: <122461.rc629467332@nixpkgs.nixlore.dev>
References: <122461@nixpkgs.nixlore.dev> <122461.rc629467332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122461#discussion_r629480560
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
> @@ -31,7 +31,7 @@ buildPythonPackage rec {
>  
>    disabledTests = lib.optionals (lib.versionOlder version "2.0") [

Thanks for the explanation.
