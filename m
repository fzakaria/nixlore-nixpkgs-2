From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Tue, 01 Sep 2020 15:47:15 +0000
Message-ID: <96873.rc481244008@nixpkgs.nixlore.dev>
In-Reply-To: <96873.rc480470596@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.rc480470596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r481244008
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -10,6 +10,8 @@ buildPythonPackage rec {
>      extension = "zip";
>    };
>  
> +  propagatedBuildInputs = [ tkinter ];
> +

I added in the unit tests, but there's a problem. See https://discourse.nixos.org/t/mktime-out-of-range-during-python-unit-tests/8848.
