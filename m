From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/adapters.nix: disable stackprotector hardening on 64-bit powerpc during static-only stages of stdenv bootstrap
Date: Wed, 20 Apr 2022 00:19:07 +0000
Message-ID: <168983.c1103286570@nixpkgs.nixlore.dev>
In-Reply-To: <168983@nixpkgs.nixlore.dev>
References: <168983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168983#issuecomment-1103286570
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed in favor of #169378, which makes the stdenv bootstrapping code do what the stdenv comments say it does.  ~~As a side effect of that, this bug gets fixed.~~
