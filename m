From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: init at 0.12.0
Date: Thu, 18 May 2023 22:33:51 +0000
Message-ID: <214428.rc1198365316@nixpkgs.nixlore.dev>
In-Reply-To: <214428.patch.c7ad6560b0f5@nixpkgs.nixlore.dev>
References: <214428@nixpkgs.nixlore.dev> <214428.patch.c7ad6560b0f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214428#discussion_r1198365316
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/frigate/default.nix b/pkgs/applications/video/frigate/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +  tflite_edgetpu_model = fetchurl {
> +    url = "https://github.com/google-coral/test_data/raw/release-frogfish/ssdlite_mobiledet_coco_qat_postprocess_edgetpu.tflite";
> +    hash = "sha256-Siviu7YU5XbVbcuRT6UnUr8PE0EVEnENNV2X+qGzVkE=";
> +  };
> +
> +  # OpenVino models
> +  # https://github.com/blakeblackshear/frigate/blob/v0.12.0/Dockerfile#L92-L95
> +  # TODO

todo
