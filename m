From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygls: 0.9.0 -> 0.9.1
Date: Thu, 01 Oct 2020 04:06:12 +0000
Message-ID: <99216.rc497972137@nixpkgs.nixlore.dev>
In-Reply-To: <99216.patch.e96420d654d7@nixpkgs.nixlore.dev>
References: <99216@nixpkgs.nixlore.dev> <99216.patch.e96420d654d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99216#discussion_r497972137
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
> @@ -23,8 +28,8 @@ buildPythonPackage rec {
>    checkPhase = "pytest";

Can you convert this to use `pytestCheckHook` instead? This way we can drop the checkPhase overwrite.

 https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook
