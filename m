From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Multiqc : init at 1.15
Date: Sat, 16 Dec 2023 13:39:20 +0000
Message-ID: <249329.rc1428812635@nixpkgs.nixlore.dev>
In-Reply-To: <249329.r1785179567@nixpkgs.nixlore.dev>
References: <249329@nixpkgs.nixlore.dev> <249329.r1785179567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249329#discussion_r1428812635
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/multiqc/default.nix b/pkgs/applications/science/biology/multiqc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "1.15";
> +  pname = "multiqc";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-zlNZoSImz0zjcsb9rRQs/irnUB/6l6x6q1RM7U216jw=";
> +  };
> +  doCheck = false;

Any chance to run the tests (at least partially), or to find out why it won't work?
