From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-flask: remove support for python 2.7
Date: Thu, 15 Oct 2020 05:07:06 +0000
Message-ID: <100525.rc505166473@nixpkgs.nixlore.dev>
In-Reply-To: <100525.rc504995970@nixpkgs.nixlore.dev>
References: <100525@nixpkgs.nixlore.dev> <100525.rc504995970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100525#discussion_r505166473
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flask/default.nix b/pkgs/development/python-modules/pytest-flask/default.nix
> @@ -12,14 +12,16 @@ buildPythonPackage rec {
>    doCheck = false;
>  
>    buildInputs = [

actually, this should be in propagatedBuildInputs, since it's a plugin trying to propagate the test runner
