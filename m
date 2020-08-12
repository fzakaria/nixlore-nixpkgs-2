From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbolator: init at 1.0.2
Date: Wed, 12 Aug 2020 20:11:14 +0000
Message-ID: <95022.rc469512068@nixpkgs.nixlore.dev>
In-Reply-To: <95022.rc469056085@nixpkgs.nixlore.dev>
References: <95022@nixpkgs.nixlore.dev> <95022.rc469056085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95022#discussion_r469512068
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/symbolator/default.nix b/pkgs/tools/misc/symbolator/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, python27Packages }:
> +
> +python27Packages.buildPythonApplication rec {

If you can fix the program yourself, to make it fully functional with Python 3 and PyGObject, even if it'd require using an "unstable" release, that'd be awesome. I don't think Nixpkgs is upto adding packages with such deprecated libraries, see https://github.com/NixOS/nixpkgs/issues/75478. 

If you do so, please contribute your work upstream, and when that's done, please don't switch to fetching `src` from your fork directly, but use `patches` to include your suggestions, with a link to the upstream PR.
