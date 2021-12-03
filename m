From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-config-native --libs --link-shared fails because it can't find libLLVM-9.so
Date: Fri, 03 Dec 2021 01:40:21 +0000
Message-ID: <127505.c985143621@nixpkgs.nixlore.dev>
In-Reply-To: <127505@nixpkgs.nixlore.dev>
References: <127505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127505#issuecomment-985143621
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed this is still happening while looking at https://github.com/NixOS/nixpkgs/issues/148117. What's weird to me is that AFAICT the .so file it's looking for is right there alongside the static libs, but it doesn't see it for some reason.
