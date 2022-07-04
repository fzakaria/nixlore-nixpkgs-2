From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openwebrx: add more codecs
Date: Mon, 04 Jul 2022 13:01:30 +0000
Message-ID: <180039.rc912982720@nixpkgs.nixlore.dev>
In-Reply-To: <180039.rc912899300@nixpkgs.nixlore.dev>
References: <180039@nixpkgs.nixlore.dev> <180039.rc912899300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180039#discussion_r912982720
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/m17-cxx-demod/default.nix b/pkgs/applications/radio/m17-cxx-demod/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mobilinkd";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-mvppkFBmmPVqvlqIqrbwGrOBih5zS5sZrV/usEhHiws=";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config boost ];

I was asking you about boost in person yesterday. boost is mostly compile-time C++ templates, not a shared library.
