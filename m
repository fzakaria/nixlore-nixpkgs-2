From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmrpflash: init at 0.9.16
Date: Sat, 28 May 2022 13:24:38 +0000
Message-ID: <167028.rc884134890@nixpkgs.nixlore.dev>
In-Reply-To: <167028.rc884027726@nixpkgs.nixlore.dev>
References: <167028@nixpkgs.nixlore.dev> <167028.rc884027726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167028#discussion_r884134890
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/nmrpflash/default.nix b/pkgs/development/embedded/nmrpflash/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "jclehner";
> +    repo   = "nmrpflash";
> +    rev    = "v${version}";
> +    sha256 = "sha256-0nqdbXf1syUe7o5hoNIKLruKxkNaUsGolfZzoQY15j4==";
> +  };
> +
> +  nativeBuildInputs = [ git pkg-config ];

The Makefile uses it to determine the version code.
