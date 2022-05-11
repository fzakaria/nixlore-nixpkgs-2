From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: package tests to validate binary interop
Date: Wed, 11 May 2022 13:58:35 +0000
Message-ID: <172563.c1123799216@nixpkgs.nixlore.dev>
In-Reply-To: <172563@nixpkgs.nixlore.dev>
References: <172563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172563#issuecomment-1123799216
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, is there a nice way to get tools like `npm` in scope in the tests? The `prisma generate` command invokes npm...

Err... When I have to use network usually I end using `outputHash` when output hash matches every time. Or end up patching something which can get very specific.

=> What is `prisma generate` trying to accomplish?

If it is downloading a JS dependency only, maybe it could be provided somehow (as is usually done with JS packages)?
