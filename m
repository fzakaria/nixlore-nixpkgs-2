From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdoc3: init at 0.9.1
Date: Tue, 20 Oct 2020 18:07:01 +0000
Message-ID: <97155.rc508734144@nixpkgs.nixlore.dev>
In-Reply-To: <97155.rc508211464@nixpkgs.nixlore.dev>
References: <97155@nixpkgs.nixlore.dev> <97155.rc508211464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97155#discussion_r508734144
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +, markdown
> +, setuptools-git
> +, setuptools_scm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pdoc3";
> +  version = "0.9.1";

Seems broken on 3.6 actually, so I just set it with pythonOlder 3.7
