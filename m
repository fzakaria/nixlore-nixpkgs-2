From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] remove some useless null asserts
Date: Mon, 09 May 2022 23:32:26 +0000
Message-ID: <172250.rc868591057@nixpkgs.nixlore.dev>
In-Reply-To: <172250.patch.5007ea281de4@nixpkgs.nixlore.dev>
References: <172250@nixpkgs.nixlore.dev> <172250.patch.5007ea281de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172250#discussion_r868591057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/gwyddion/default.nix b/pkgs/applications/science/chemistry/gwyddion/default.nix
> @@ -1,36 +1,22 @@
>  { lib, stdenv, fetchurl, gtk2, pkg-config, fftw, file,
> -  pythonSupport ? false, pythonPackages ? null,

That is exactly what I am always talking about. Things are just forgotten and left behind in a broken state and no one notices.
