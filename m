From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Thu, 28 Sep 2023 04:41:01 +0000
Message-ID: <256884.rc1339517921@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1339517921
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/justbuild/default.nix b/pkgs/development/tools/build-managers/justbuild/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "just-buildsystem";
> +    repo = "justbuild";
> +    rev = "v${version}";
> +    sha256 = "sha256-5Fz/ID7xKbt6pq2B5/MOS6f2xUnKGvmNAYuPboPwKJY=";
> +  };
> +
> +  bazelapi = fetchurl {

Why not fetchFromGitHub?
