From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.array-record: init at 0.4.0
Date: Fri, 07 Jul 2023 21:37:34 +0000
Message-ID: <241469.rc1256506569@nixpkgs.nixlore.dev>
In-Reply-To: <241469.patch.fe111c9311dd@nixpkgs.nixlore.dev>
References: <241469@nixpkgs.nixlore.dev> <241469.patch.fe111c9311dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241469#discussion_r1256506569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-record/default.nix b/pkgs/development/python-modules/array-record/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit version format;
> +    pname = "array_record";
> +    dist = "py310";
> +    python = "py310";

This does not work for python 3.11 or pypy. Not sure if python has attrs for that.
