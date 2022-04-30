From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: add a warning for maintainerless derivations
Date: Sat, 30 Apr 2022 07:31:05 +0000
Message-ID: <170992.c1113939735@nixpkgs.nixlore.dev>
In-Reply-To: <170992@nixpkgs.nixlore.dev>
References: <170992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170992#issuecomment-1113939735
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know... this approach feels too annoying.  Just look at the `hello` example.  It's very trivial package, but there already you get warnings for many packages that intuitively don't much relate to the package.  Also, it will bother on every evaluation, i.e. any time it's used; that's just not useful IMHO.
