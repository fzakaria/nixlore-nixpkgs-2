From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crispy-doom: fixed CVE-2020-14983
Date: Sun, 05 Jul 2020 18:23:04 +0000
Message-ID: <92236.c653921888@nixpkgs.nixlore.dev>
In-Reply-To: <92236@nixpkgs.nixlore.dev>
References: <92236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92236#issuecomment-653921888
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made two changes to the commit:

* The hashes were incorrect. Note that fetchpatch does some normalization, so the hash is not the same as `fetchurl`/`nix-prefetch-url`.
* Used `nixpkgs-fmt` to make the formatting a bit more canonical (just some spacing changes).

I will merge this once ofborg is also happy.
