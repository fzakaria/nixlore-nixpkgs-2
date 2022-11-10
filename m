From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Thu, 10 Nov 2022 14:38:51 +0000
Message-ID: <200475.c1310390453@nixpkgs.nixlore.dev>
In-Reply-To: <200475@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#issuecomment-1310390453
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for nixpkgs, try `node2nix`. If it doesn't work for you switch to `buildNpmPackage`

I disagree for a few reasons, mainly that the current package set (`node-packages.nix`):
  - takes hours to generate
  - updates affect other packages
  - is very large
