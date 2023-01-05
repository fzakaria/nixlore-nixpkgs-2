From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.notify-run: init at 0.0.15
Date: Thu, 05 Jan 2023 12:08:07 +0000
Message-ID: <208611.rc1062404884@nixpkgs.nixlore.dev>
In-Reply-To: <208611.patch.d2b722ce5dc4@nixpkgs.nixlore.dev>
References: <208611@nixpkgs.nixlore.dev> <208611.patch.d2b722ce5dc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208611#discussion_r1062404884
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notify-run/default.nix b/pkgs/development/python-modules/notify-run/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-OjNBb01dzkcOwMC4WNxayyC26nRCmTCnRS+OI+nLc6Q=";
> +  };
> +
> +  nativeBuildInputs = [ ];
> +
> +  checkInputs = [ ];

Don't need to specify these if no inputs required
