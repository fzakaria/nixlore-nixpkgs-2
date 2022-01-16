From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] realesrgan-ncnn-vulkan: init at 0.1.3.2
Date: Sun, 16 Jan 2022 19:44:15 +0000
Message-ID: <152474.rc785486261@nixpkgs.nixlore.dev>
In-Reply-To: <152474.rc777007616@nixpkgs.nixlore.dev>
References: <152474@nixpkgs.nixlore.dev> <152474.rc777007616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152474#discussion_r785486261
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "xinntao";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-eLAIlOl1sUxijeVPFG+NscZGxDdtrQqVkMuxhegESHk=";
> +  } + /src;
> +

There was more to patch, but that was a nice start, thx
