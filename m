From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Fri, 23 Apr 2021 22:51:05 +0000
Message-ID: <120472.rc619531319@nixpkgs.nixlore.dev>
In-Reply-To: <120472.patch.bc87805d5587@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.patch.bc87805d5587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r619531319
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omrdatasettools/default.nix b/pkgs/development/python-modules/omrdatasettools/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    "test_download_extract_and_render_all_symbols"
> +    "test_download_of_rebelo2_dataset"
> +    "test_download_extract_and_draw_bitmaps"
> +    # Other failures
> +    "test_render_node_masks_instance_segmentation_of_staff_blobs"
> +    "test_render_node_masks_instance_segmentation_of_staff_lines"
> +    "test_render_node_masks_semantic_segmentation_of_nodes"
> +  ];

Start by using `disabledTestPaths` for `omrdatasettools/tests/test_downloader.py`, that should reduce the list quite a bit.
