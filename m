From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.hyperscan: init at 0.6.0
Date: Sun, 01 Oct 2023 09:42:27 +0000
Message-ID: <258283.c1742024151@nixpkgs.nixlore.dev>
In-Reply-To: <258283@nixpkgs.nixlore.dev>
References: <258283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258283#issuecomment-1742024151
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
> * secretscanner

I have restricted platforms to `x86_64-linux` as it depends on hyperscan and earlier was built only on `x86_64-linux`. Are you ok with that @fabaff ?
