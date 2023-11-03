From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: init at unstable-2023-08-20
Date: Fri, 03 Nov 2023 13:06:10 +0000
Message-ID: <251000.rc1381655531@nixpkgs.nixlore.dev>
In-Reply-To: <251000.patch.e27c6c0922e7@nixpkgs.nixlore.dev>
References: <251000@nixpkgs.nixlore.dev> <251000.patch.e27c6c0922e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251000#discussion_r1381655531
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/stable-diffusion-cpp/default.nix b/pkgs/tools/graphics/stable-diffusion-cpp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +let
> +  pythonEnv = python3.withPackages (ps: with ps; [ numpy torch safetensors pytorch-lightning ]);
> +in
> +
> +stdenv.mkDerivation {
> +  pname = "stable-diffusion-cpp";
> +  version = "unstable-2023-08-20";

By now, the latest commit is from 28th october.
