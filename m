From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cpython: drop python 3.5/3.6 logic, patches, packages
Date: Mon, 28 Nov 2022 16:20:11 +0000
Message-ID: <203385.rc1033754210@nixpkgs.nixlore.dev>
In-Reply-To: <203385.patch.19e6e26e8a43@nixpkgs.nixlore.dev>
References: <203385@nixpkgs.nixlore.dev> <203385.patch.19e6e26e8a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203385#discussion_r1033754210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sniffio/default.nix b/pkgs/development/python-modules/sniffio/default.nix
> @@ -1,27 +1,22 @@
> [...]
>  
> -  propagatedBuildInputs = lib.optionals (pythonOlder "3.7") [ contextvars ];
> -
> -  checkInputs = [ pytest curio ];
> -
> -  checkPhase = ''
> -    pytest
> -  '';

In this commit are a few unrelated changes which could maybe be moved to their own commits.
