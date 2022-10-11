From: "amuricys" <amuricys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell language server fails to build on aarch64-darwin
Date: Tue, 11 Oct 2022 11:55:21 +0000
Message-ID: <194367.c1274564762@nixpkgs.nixlore.dev>
In-Reply-To: <194367@nixpkgs.nixlore.dev>
References: <194367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194367#issuecomment-1274564762
X-GitHub-Login: amuricys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also hit this issue (i am the original reddit poster), and your solution does help for HLS @maralorn , thanks! no idea why it's so hard to understand the overriding APIs for different packages, so your tip is quite useful (to use `disableCabalFlag`).

however the segfault on clang still occurs in other packages, like ormolu's 0.5.0.1 version and Agda, which is why i don't think the solution here is sustainable and might just reflect a more general issue in nixpkgs for M1 mac, and not specifically the fault of broken packages for the HLS plugins. I created another reddit post on the much more general topic of overriding clang (nicely illustrates how I suck at Nix) https://www.reddit.com/r/Nix/comments/y16z7w/how_to_override_clang_in_macos/
as you say, it might not help at all, but seems like it might still be worth trying, if nothing else to help people (me) get past this conceptual hurdle haha
