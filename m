From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbb: 2019_U9 -> 2021.1.1
Date: Wed, 13 Jan 2021 11:06:56 +0000
Message-ID: <109113.c759377592@nixpkgs.nixlore.dev>
In-Reply-To: <109113@nixpkgs.nixlore.dev>
References: <109113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109113#issuecomment-759377592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109113` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- cq-editor
- pdal
- sysdig

  10 packages failed to build and are new build failures:

- blender: log was empty
- inkcut: log was empty
- openimagedenoise: log https://termbin.com/13kg <https://termbin.com/13kg>
- python37Packages.cadquery: log was empty
- python37Packages.enamlx: log was empty
- python37Packages.pythonocc-core: log was empty
- python38Packages.enamlx: log was empty
- python38Packages.pythonocc-core: log was empty
- python39Packages.enamlx: log was empty
- python39Packages.pythonocc-core: log was empty

6 packages built:

- bowtie2
- embree
- python37Packages.tiledb
- python38Packages.tiledb
- tbb
- tiledb
