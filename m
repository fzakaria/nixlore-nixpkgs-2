From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: make auditable the default
Date: Sat, 22 Apr 2023 20:56:53 +0000
Message-ID: <223320.c1518794173@nixpkgs.nixlore.dev>
In-Reply-To: <223320@nixpkgs.nixlore.dev>
References: <223320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223320#issuecomment-1518794173
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `pkgsCross.*.cargo`.

Fix: https://github.com/NixOS/nixpkgs/pull/227683
