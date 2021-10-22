From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: Make msize larger to silence warning
Date: Fri, 22 Oct 2021 16:02:38 +0000
Message-ID: <142577.c949762187@nixpkgs.nixlore.dev>
In-Reply-To: <142577@nixpkgs.nixlore.dev>
References: <142577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142577#issuecomment-949762187
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build --expr 'with import ./. {}; vmTools.runInLinuxVM (runCommand "true" {} "true")'` in a nixpkgs checkout
