From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbb: 2019_U9 -> 2021.1.1
Date: Wed, 13 Jan 2021 07:48:42 +0000
Message-ID: <109113.c759270243@nixpkgs.nixlore.dev>
In-Reply-To: <109113@nixpkgs.nixlore.dev>
References: <109113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109113#issuecomment-759270243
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

  16 packages failed to build and are new build failures:

- blender: log was empty
- bowtie2: log was empty
- embree: log was empty
- inkcut: log was empty
- openimagedenoise: log was empty
- python37Packages.cadquery: log was empty
- python37Packages.enamlx: log was empty
- python37Packages.pythonocc-core: log was empty
- python37Packages.tiledb: log was empty
- python38Packages.enamlx: log was empty
- python38Packages.pythonocc-core: log was empty
- python38Packages.tiledb: log was empty
- python39Packages.enamlx: log was empty
- python39Packages.pythonocc-core: log was empty
- tbb: log https://termbin.com/bf20 <https://termbin.com/bf20>
- tiledb: log was empty

@mic92 same error I think.
