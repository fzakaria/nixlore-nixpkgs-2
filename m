From: "Kritnich" <Kritnich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcb2gcode: init at 2.1.0
Date: Tue, 26 Jan 2021 10:14:59 +0000
Message-ID: <101976.rc564396897@nixpkgs.nixlore.dev>
In-Reply-To: <101976.rc563222262@nixpkgs.nixlore.dev>
References: <101976@nixpkgs.nixlore.dev> <101976.rc563222262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101976#discussion_r564396897
X-GitHub-Login: Kritnich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pcb2gcode/default.nix b/pkgs/tools/misc/pcb2gcode/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pcb2gcode";
> +    repo = "pcb2gcode";
> +    rev = "v${version}";
> +    sha256 = "0nzglcyh6ban27cc73j4l7w7r9k38qivq0jz8iwnci02pfalw4ry";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config bash ];

It is, I added it as an impromptu fix for the issues you were having with building it before. Not sure if it had any effect, but I can remove it.
