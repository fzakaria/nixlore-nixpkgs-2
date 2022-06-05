From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] python39Packages.manticore: relax crytic-compile constraint
Date: Sun, 05 Jun 2022 12:20:21 +0000
Message-ID: <174260.c1146794691@nixpkgs.nixlore.dev>
In-Reply-To: <174260@nixpkgs.nixlore.dev>
References: <174260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174260#issuecomment-1146794691
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.broken` attribute is set twice: https://github.com/NixOS/nixpkgs/blob/020e7660433fda272bac8d8c20983516ff2735b2/pkgs/development/python-modules/manticore/default.nix#L128-L136
