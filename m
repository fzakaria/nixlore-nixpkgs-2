From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Thu, 09 Sep 2021 10:38:20 +0000
Message-ID: <137038.rc705206173@nixpkgs.nixlore.dev>
In-Reply-To: <137038.rc705091867@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev> <137038.rc705091867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#discussion_r705206173
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/add_testing_data.patch b/pkgs/development/python-modules/scikit-image/add_testing_data.patch
> @@ -0,0 +1,18 @@
> [...]
> +--- a/skimage/data/setup.py
> ++++ b/skimage/data/setup.py
> +@@ -11,7 +11,12 @@ def configuration(parent_package='', top_path=None):
> +     # further notice.
> +     # Testing data and additional datasets should only
> +     # be made available via pooch
> +-    config.add_data_files(*legacy_datasets)
> ++    #config.add_data_files(*legacy_datasets)

Thanks!
