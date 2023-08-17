From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Thu, 17 Aug 2023 18:49:21 +0000
Message-ID: <235990.c1682793995@nixpkgs.nixlore.dev>
In-Reply-To: <235990@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#issuecomment-1682793995
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you use this? When I try this on macos
> 
> ```
> nix build nixpkgs#legacyPackages.x86_64-darwin.pkgsStatic.hello
> ```
> 
> I get this error message
> 
> ```
> error: don't yet have a `targetPackages.darwin.LibsystemCross for x86_64-apple-darwin`
> ```

https://github.com/NixOS/nixpkgs/issues/180771
