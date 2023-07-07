From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.array-record: init at 0.4.0
Date: Fri, 07 Jul 2023 22:01:23 +0000
Message-ID: <241469.rc1256532829@nixpkgs.nixlore.dev>
In-Reply-To: <241469.rc1256506569@nixpkgs.nixlore.dev>
References: <241469@nixpkgs.nixlore.dev> <241469.rc1256506569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241469#discussion_r1256532829
X-GitHub-Login: GaetanLepage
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

The binaries for python 3.11 are not distributed.
I have set `disabled = pythonVersion != "3.10"`.
