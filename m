From: "ehamberg" <ehamberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zydis: split zycore into separate derivation
Date: Fri, 11 Oct 2024 15:45:43 +0000
Message-ID: <211791.c2407681976@nixpkgs.nixlore.dev>
In-Reply-To: <211791@nixpkgs.nixlore.dev>
References: <211791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211791#issuecomment-2407681976
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you try whether adding the Zydis dependency with `(pkgs.zydis.overrideAttrs (_: _: { propagatedBuildInputs = [pkgs.zydis.zycore]; })) r`esolves the issue?

It did! Thanks!
