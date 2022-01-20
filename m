From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Document system.build.toplevel
Date: Thu, 20 Jan 2022 22:50:09 +0000
Message-ID: <155883.c1017995792@nixpkgs.nixlore.dev>
In-Reply-To: <155883@nixpkgs.nixlore.dev>
References: <155883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155883#issuecomment-1017995792
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this blocked on #146882?

This PR does not evaluate:

    error: The option `system.build' in `nixpkgs/nixos/modules/system/build.nix' is a prefix of options in `nixpkgs/nixos/modules/system/activation/top-level.nix'.

This behavior could be considered an artifact of the module system's development history, but if you stop squinting, it's a bug :)
