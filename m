From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hslua-core: skip tests for Musl
Date: Tue, 07 Feb 2023 01:36:24 +0000
Message-ID: <214942.c1420041912@nixpkgs.nixlore.dev>
In-Reply-To: <214942@nixpkgs.nixlore.dev>
References: <214942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214942#issuecomment-1420041912
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I've confirmed that with this change, now `pkgsMusl.haskellPackages.hslua` is able to be compiled again.

This should be available on `master` when https://github.com/NixOS/nixpkgs/pull/213089 is merged in.
