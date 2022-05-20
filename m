From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix build error for aarch64+Musl
Date: Fri, 20 May 2022 19:13:31 +0000
Message-ID: <173595.c1133230462@nixpkgs.nixlore.dev>
In-Reply-To: <173595@nixpkgs.nixlore.dev>
References: <173595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173595#issuecomment-1133230462
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation that failed on OfBorg worked for me on the aarch64 community builder, so let's retry:

@OfBorg build pkgsMusl.valgrind
