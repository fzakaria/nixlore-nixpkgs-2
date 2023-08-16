From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Wed, 16 Aug 2023 12:59:56 +0000
Message-ID: <235990.c1680560318@nixpkgs.nixlore.dev>
In-Reply-To: <235990@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#issuecomment-1680560318
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you use this? When I try this on macos
```
nix build nixpkgs#legacyPackages.x86_64-darwin.pkgsStatic.hello
```
I get this error message
```
error: don't yet have a `targetPackages.darwin.LibsystemCross for x86_64-apple-darwin`
```
