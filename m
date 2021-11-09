From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 16:26:43 +0000
Message-ID: <144253.rc745791163@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.a6a5114653c9@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.a6a5114653c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745791163
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polarizationsolver/default.nix b/pkgs/development/python-modules/polarizationsolver/default.nix
> @@ -0,0 +1,34 @@
> +{ buildPythonPackage, lib, fetchFromGitLab, python
> +, numpy, scipy, periodictable, fields

divide into one line per argument
