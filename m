From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Mon, 01 Feb 2021 23:32:43 +0000
Message-ID: <104091.c771234946@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-771234946
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The musl bootstrap uses gcc7 which is too old.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/bootstrap-files/x86_64-musl.nix
