From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.twisted: 22.8.0 -> 22.10.0
Date: Tue, 15 Nov 2022 20:50:43 +0000
Message-ID: <201130.rc1023246441@nixpkgs.nixlore.dev>
In-Reply-To: <201130.patch.f281935aaa36@nixpkgs.nixlore.dev>
References: <201130@nixpkgs.nixlore.dev> <201130.patch.f281935aaa36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201130#discussion_r1023246441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
> @@ -128,6 +121,7 @@ buildPythonPackage rec {
>    checkInputs = [
>      git
>      glibcLocales
> +    hypothesis

That explains why some tests failed when I tried to update but I couldn't find an error log so I had no clue.
