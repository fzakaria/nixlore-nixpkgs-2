From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: bash -> bashNonInteractive & bashInteractive -> bash
Date: Sat, 18 Dec 2021 22:20:15 +0000
Message-ID: <151227.c997292575@nixpkgs.nixlore.dev>
In-Reply-To: <151227@nixpkgs.nixlore.dev>
References: <151227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151227#issuecomment-997292575
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if i remove `${stdenv.shellPackage}` from bash/5.1.nix then there is no `error: attribute 'shellPackage' missing` error
