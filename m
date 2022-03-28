From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchpatch: add throwBool, reason, condition, path
Date: Mon, 28 Mar 2022 23:07:07 +0000
Message-ID: <166151.c1081237073@nixpkgs.nixlore.dev>
In-Reply-To: <166151@nixpkgs.nixlore.dev>
References: <166151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166151#issuecomment-1081237073
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `throwBool = lib.versionAtLeast version "2.1.0";` so people won't forget to remove conditional patches

Won't already applied patches cause the build to fail? I think those build errors are clear enough: "Reversed (or previously applied) patch detected!"

> `condition = stdenv.isAarch64;` so no `lib.optional` needed so we can evaluate the throwBool

I don't understand this, can you elaborate?
