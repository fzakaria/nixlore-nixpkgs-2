From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.quart: init at 0.15.1
Date: Sun, 11 Jul 2021 16:52:41 +0000
Message-ID: <129864.rc667508205@nixpkgs.nixlore.dev>
In-Reply-To: <129864@nixpkgs.nixlore.dev>
References: <129864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129864#discussion_r667508205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "pgjones";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "036ip3lwpf4wkssmfpsdxnw46ncpafzwfswvsvkngbm9gnf1v4r7";
> +  };
> +
> +  patches = [ ./no-coverage.patch ];

Use substituteInPlace for this.
