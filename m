From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcb2gcode: init at 2.1.0
Date: Sun, 24 Jan 2021 01:31:10 +0000
Message-ID: <101976.rc563222262@nixpkgs.nixlore.dev>
In-Reply-To: <101976.patch.91efec3c7b70@nixpkgs.nixlore.dev>
References: <101976@nixpkgs.nixlore.dev> <101976.patch.91efec3c7b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101976#discussion_r563222262
X-GitHub-Login: SuperSandro2000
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

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ];
```

isn't bash part of the stdenv?
