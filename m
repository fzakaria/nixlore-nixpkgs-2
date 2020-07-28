From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: revamp
Date: Tue, 28 Jul 2020 07:21:30 +0000
Message-ID: <93715.c664825635@nixpkgs.nixlore.dev>
In-Reply-To: <93715@nixpkgs.nixlore.dev>
References: <93715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93715#issuecomment-664825635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any guidance on how to run this on my local NixOS?

There are various ways, e.g. use parameter `-I nixpkgs=/path` (accepted by `nixos-rebuild`, `nix-*` and even new `nix`), where `/path` can even be like https://github.com/nixos/nixpkgs/archive/master.tar.gz
