From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest_xdist: 2.1.0 -> 2.2.0
Date: Sun, 24 Jan 2021 03:12:11 +0000
Message-ID: <110601.rc563229831@nixpkgs.nixlore.dev>
In-Reply-To: <110601.rc563163052@nixpkgs.nixlore.dev>
References: <110601@nixpkgs.nixlore.dev> <110601.rc563163052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110601#discussion_r563229831
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-forked/default.nix b/pkgs/development/python-modules/pytest-forked/default.nix
> @@ -14,19 +14,14 @@ buildPythonPackage rec {
>      sha256 = "6aa9ac7e00ad1a539c41bec6d21011332de671e938c7637378ec9710204e37ca";
>    };
>  
> -  buildInputs = [ pytest setuptools_scm ];

pytest should go in `propagatedBuildInputs` and `setuptools_scm` should go into nativeBuildInputs
