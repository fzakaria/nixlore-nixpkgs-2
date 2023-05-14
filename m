From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Sun, 14 May 2023 11:17:42 +0000
Message-ID: <120472.rc1193126786@nixpkgs.nixlore.dev>
In-Reply-To: <120472.patch.bc87805d5587@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.patch.bc87805d5587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r1193126786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omrdatasettools/default.nix b/pkgs/development/python-modules/omrdatasettools/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "test_download_extract_and_draw_bitmaps"
> +    # Other failures
> +    "test_render_node_masks_instance_segmentation_of_staff_blobs"
> +    "test_render_node_masks_instance_segmentation_of_staff_lines"
> +    "test_render_node_masks_semantic_segmentation_of_nodes"
> +  ];
> +
> +  meta = with lib; {

changelog: https://github.com/apacha/OMR-Datasets/releases/tag/${version}
