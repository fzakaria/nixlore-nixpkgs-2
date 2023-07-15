From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git produce wrong hash on git LFS
Date: Sat, 15 Jul 2023 12:53:43 +0000
Message-ID: <89926.c1636757984@nixpkgs.nixlore.dev>
In-Reply-To: <89926@nixpkgs.nixlore.dev>
References: <89926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89926#issuecomment-1636757984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Github uses `Git LFS` to store binary files in repos.

that is not quite right, GitHub only does that if it got configured.

This is related to GitHub not adding the files in the archive download, see https://github.com/git-lfs/git-lfs/issues/903
