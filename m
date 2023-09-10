From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachier: init at 2.2.1
Date: Sun, 10 Sep 2023 00:08:21 +0000
Message-ID: <254252.rc1320668219@nixpkgs.nixlore.dev>
In-Reply-To: <254252.rc1320612099@nixpkgs.nixlore.dev>
References: <254252@nixpkgs.nixlore.dev> <254252.rc1320612099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254252#discussion_r1320668219
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymongo-inmemory/default.nix b/pkgs/development/python-modules/pymongo-inmemory/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pymongo
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    click

Good catch! :smiley:

In my own projects I've included click as a dev dependency because i use it in dev-only utility scripts, so i didn't think twice about it.
