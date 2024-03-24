From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anylogic-ple: init at 8.8.6
Date: Sun, 24 Mar 2024 06:50:24 +0000
Message-ID: <224169.rc1536751080@nixpkgs.nixlore.dev>
In-Reply-To: <224169.rc1163838596@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev> <224169.rc1163838596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169#discussion_r1536751080
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      url = "https://files.anylogic.com/${pname}-${version}.linux.x86_64.tgz.bin";
> +      sha256 = "0n372fq6q1pr0y3qxwdf5xxx9phmlyrjjgji861qilrqdg4cmzcp";
> +    };
> +
> +    nativeBuildInputs = [copyDesktopItems gnutar];
> +    buildInputs = [steam-run];
> +
> +    unpackPhase = ":";

right
