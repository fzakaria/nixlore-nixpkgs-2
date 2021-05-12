From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtfeedback: init at unstable-2018-09-03
Date: Wed, 12 May 2021 20:25:05 +0000
Message-ID: <121934.rc631373226@nixpkgs.nixlore.dev>
In-Reply-To: <121934.patch.d4af467dc1e2@nixpkgs.nixlore.dev>
References: <121934@nixpkgs.nixlore.dev> <121934.patch.d4af467dc1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121934#discussion_r631373226
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtfeedback/default.nix b/pkgs/development/libraries/qtfeedback/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "qt";
> +    repo = "qtfeedback";
> +    rev = "a14bd0bb1373cde86e09e3619fb9dc70f34c71f2";
> +    sha256 = "0kiiffvriagql1cark6g1qxy7l9c3q3s13cx3s2plbz19nlnikj7";
> +  };
> +
> +  nativeBuildInputs = [
> +    git

Did you add that when you were testing the `git init` way? I don't think it's needed.
