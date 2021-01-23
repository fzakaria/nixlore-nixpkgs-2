From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest_xdist: 2.1.0 -> 2.2.0
Date: Sat, 23 Jan 2021 15:07:42 +0000
Message-ID: <110601.rc563163052@nixpkgs.nixlore.dev>
In-Reply-To: <110601.patch.7267c7bade71@nixpkgs.nixlore.dev>
References: <110601@nixpkgs.nixlore.dev> <110601.patch.7267c7bade71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110601#discussion_r563163052
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-forked/default.nix b/pkgs/development/python-modules/pytest-forked/default.nix
> @@ -14,19 +14,14 @@ buildPythonPackage rec {
>      sha256 = "6aa9ac7e00ad1a539c41bec6d21011332de671e938c7637378ec9710204e37ca";
>    };
>  
> -  buildInputs = [ pytest setuptools_scm ];

Should `pytest` remain in `buildInputs` since it's listed in `install_requires` but we support multiple versions of `pytest`?
