From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 13 Jun 2023 13:29:59 +0000
Message-ID: <225401.c1589322710@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1589322710
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is supposed to be on `src`. The problem lies that if i have a `patches = [ 0001-test.patch ]`, it applies correctly and it all works well. But the final result will include the patch file in its output, for example `$out/share/php/package-name/0001-test.patch`. Maybe this is expected, but i don't think i have seen a builder also export the patch file itself before.
