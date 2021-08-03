From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 104: libressl-3.1.5: 2 advisories [7.1]
Date: Tue, 03 Aug 2021 06:52:50 +0000
Message-ID: <132137.c891584249@nixpkgs.nixlore.dev>
In-Reply-To: <132137@nixpkgs.nixlore.dev>
References: <132137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132137#issuecomment-891584249
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like https://github.com/NixOS/nixpkgs/blob/677dc1b93b3c33f66ea66444516baf3c3e2d0aad/pkgs/development/libraries/libressl/default.nix#L66-L69 is the only vulnerable version in nixpkgs. I can't find any packages that rely on it: https://search.nix.gsc.io/?q=libressl_3_1&i=fosho&files=&repos=
