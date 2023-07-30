From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: init at 1.0.9
Date: Sun, 30 Jul 2023 23:11:57 +0000
Message-ID: <246010.rc1278634692@nixpkgs.nixlore.dev>
In-Reply-To: <246010.rc1278634591@nixpkgs.nixlore.dev>
References: <246010@nixpkgs.nixlore.dev> <246010.rc1278634591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246010#discussion_r1278634692
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/farge/default.nix b/pkgs/tools/misc/farge/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sdushantha";
> +    repo = "farge";
> +    rev = "2ff6669e2350644d4f0b1bd84526efe5eae3c302";
> +    hash = "sha256-vCMuFMGcI4D4EzbSsXeNGKNS6nBFkfTcAmSzb9UMArc=";
> +  };
> +
> +  buildInputs = [ bash bc feh ]

Yes, it is needed for running the script.
