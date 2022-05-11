From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: package tests to validate binary interop
Date: Wed, 11 May 2022 14:05:20 +0000
Message-ID: <172563.c1123808011@nixpkgs.nixlore.dev>
In-Reply-To: <172563@nixpkgs.nixlore.dev>
References: <172563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172563#issuecomment-1123808011
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha. Do not ask what `prisma generate` tries to do... I'm a Rust engineer here, not really touching our javascript/typescript stuff at all... I know there's some binary download logic and it seems it tries to invoke `npm` at some point.

But seriously, whatever we have here now will definitely error if the CLI tooling does not create a database correctly. Anything extra then would be to test the client, but there we need the `@prisma/client` somehow to nixpkgs, and a way to use the library from our test code.
