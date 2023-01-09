From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Mon, 09 Jan 2023 11:51:17 +0000
Message-ID: <200864.c1375510714@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-1375510714
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we look back at the 8.1.12 issue it was the same failing test: `Bug #68996 (Invalid free of CG(interned_empty_string)) [tests/bug68996.phpt]`. I might _assume_ that pulling from Hydra works for me but my machine can't build it.
