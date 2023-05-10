From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glasgow: update, fix failing build
Date: Wed, 10 May 2023 22:08:12 +0000
Message-ID: <231177.rc1190435669@nixpkgs.nixlore.dev>
In-Reply-To: <231177.patch.8788d838f1f8@nixpkgs.nixlore.dev>
References: <231177@nixpkgs.nixlore.dev> <231177.patch.8788d838f1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231177#discussion_r1190435669
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
> @@ -9,28 +9,31 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "glasgow";
> -  version = "unstable-2021-12-12";
> +  version = "unstable-2023-04-15";
>    # python software/setup.py --version
>    realVersion = "0.1.dev1679+g${lib.substring 0 7 src.rev}";

I'm not sure how to update this now, this change includes migrating from `setup.py` to `pyproject.toml` and (I'm assuming) as a result now `python software/setup.py --version` is... `0.0.0`?
