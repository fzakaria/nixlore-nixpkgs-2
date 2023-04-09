From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doas-sudo-shim: init at 0.1.1
Date: Sun, 09 Apr 2023 09:25:11 +0000
Message-ID: <224487.rc1161254295@nixpkgs.nixlore.dev>
In-Reply-To: <224487.rc1161180098@nixpkgs.nixlore.dev>
References: <224487@nixpkgs.nixlore.dev> <224487.rc1161180098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224487#discussion_r1161254295
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas-sudo-shim/default.nix b/pkgs/tools/security/doas-sudo-shim/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    repo = "doas-sudo-shim";
> +    rev = "v${version}";
> +    sha256 = "QYVqGxeWC7Tiz8aNY/LukwG4EW0km/RunGEfkzY/A38=";
> +  };
> +
> +  nativeBuildInputs = [ asciidoctor makeBinaryWrapper ];
> +  buildInputs = [ bash coreutils gawk glibc util-linux ];
> +  checkInputs = [ gnugrep ];

Done
