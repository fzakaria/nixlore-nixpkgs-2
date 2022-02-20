From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Sun, 20 Feb 2022 01:52:29 +0000
Message-ID: <152957.rc810557775@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc810548762@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc810548762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r810557775
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -1,39 +1,39 @@
> [...]
> -, cloudpickle
> -, scipy
> -, sphinx
> -, matplotlib
> -, fpdf
> +{
> +  lib,
> +  buildPythonPackage,

Yeah, I thought the same
