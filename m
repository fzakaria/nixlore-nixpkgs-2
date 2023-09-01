From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/impure.nix: fix overlay directory check
Date: Fri, 01 Sep 2023 14:51:58 +0000
Message-ID: <249165.c1702880628@nixpkgs.nixlore.dev>
In-Reply-To: <249165@nixpkgs.nixlore.dev>
References: <249165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249165#issuecomment-1702880628
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just use `lib.filesystem.isDirectory` instead. It won't be a problem to import `lib` in this file
