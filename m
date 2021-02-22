From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natron: 2.1.9 -> 2.3.15
Date: Mon, 22 Feb 2021 01:36:51 +0000
Message-ID: <113314.rc579904289@nixpkgs.nixlore.dev>
In-Reply-To: <113314.r594913865@nixpkgs.nixlore.dev>
References: <113314@nixpkgs.nixlore.dev> <113314.r594913865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113314#discussion_r579904289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/shiboken.nix b/pkgs/development/python-modules/pyside/shiboken.nix
> @@ -18,7 +18,6 @@ buildPythonPackage rec {
>    pname = "pyside-shiboken";
>    version = "1.2.4";
>    format = "other";
> -  disabled = !isPy3k;

Please put this into a separate commit. Is this an accident or did you test that it now works for python3?
