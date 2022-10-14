From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: remove `inherit (*xorg) *`'s
Date: Fri, 14 Oct 2022 12:48:35 +0000
Message-ID: <195874.c1278964649@nixpkgs.nixlore.dev>
In-Reply-To: <195874@nixpkgs.nixlore.dev>
References: <195874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195874#issuecomment-1278964649
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does that mean `inherit (darwin.apple_sdk.frameworks)` are also discouraged?

yes, we should avoid using args to pass packages in callPackage

The practice of inheriting from the darwin set started before 2016 which is when splicing was added
