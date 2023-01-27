From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Fri, 27 Jan 2023 00:17:43 +0000
Message-ID: <212426.rc1088467781@nixpkgs.nixlore.dev>
In-Reply-To: <212426@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#discussion_r1088467781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/jazz2/default.nix b/pkgs/games/jazz2/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "jazz2-native";
> +    rev = version;
> +    sha256 = "sha256-VJqF6fvg3kYVl4zWuo4z4QuDFRGWq5B4N0u/cI7jaKo=";
> +  };
> +
> +  buildInputs = [ libGL SDL2 zlib glew glfw openal libvorbis libopenmpt ];
> +  nativeBuildInputs = [ cmake ];
> +  propagatedBuildInputs = [ xorg.libSM xorg.libICE xorg.libXext ];

Why do we need to propagate those?
