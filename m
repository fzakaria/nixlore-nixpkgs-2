From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certifi: Update and use system ca-bundle
Date: Fri, 09 Dec 2022 09:39:36 +0000
Message-ID: <205127.c1344077133@nixpkgs.nixlore.dev>
In-Reply-To: <205127@nixpkgs.nixlore.dev>
References: <205127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205127#issuecomment-1344077133
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build of `python3.pkgs.sphinx`:
https://hydra.nixos.org/log/mlnd1mlnk9gr9zg79p5yqxbdkyf82mvq-python3.10-sphinx-5.1.1.drv
(I checked that reverting this merge fixes it.)
