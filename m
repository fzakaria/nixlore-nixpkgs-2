From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Thu, 18 May 2023 21:17:44 +0000
Message-ID: <231548.rc1198315706@nixpkgs.nixlore.dev>
In-Reply-To: <231548.patch.5941d9841805@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.patch.5941d9841805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1198315706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "QCoDeS";
> +    repo = "Qcodes_contrib_drivers";
> +    rev = "v${version}";
> +    sha256 = "sha256-WDyFt9xIyyz4fFw47p9ztB3yFCZtMpUf3EkPMZ4JLVk=";
> +  };
> +
> +  buildInputs = [ setuptools versioningit ];

same here
