From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: init at 0.0-2172-g238b6df6
Date: Wed, 24 Aug 2022 19:24:32 +0000
Message-ID: <186224.rc954214639@nixpkgs.nixlore.dev>
In-Reply-To: <186224.patch.5f90d90447d0@nixpkgs.nixlore.dev>
References: <186224@nixpkgs.nixlore.dev> <186224.patch.5f90d90447d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186224#discussion_r954214639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/verible/default.nix b/pkgs/development/tools/verible/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +buildBazelPackage rec {
> +  pname = "verible";
> +  version = "v0.0-2172-g238b6df6";
> +
> +  # These environment variables are read in bazel/build-version.py to create
> +  # a build string. Otherwise it would attempt to extract it from .git/.
> +  GIT_DATE = "2022-08-08";
> +  GIT_VERSION = "${version}";

```suggestion
  GIT_VERSION = version;
```
