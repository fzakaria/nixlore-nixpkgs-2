From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Wed, 31 Aug 2022 01:52:01 +0000
Message-ID: <188322.c1232356421@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1232356421
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this patch on aarch64 results in an `invalid arch name '-arch arm64e'` error when building the scripting extension, similar to what was reported in [this discourse thread](https://discourse.nixos.org/t/nixpkgs-aarch64-darwin-build-m1-uses-wrong-old-clang-how-to-fix/18368/2). It looks like the version of Clang being used (clang-11) is too old to support arm64e (which is weird to me, I thought the xcodebuild package wrapped around Xcode's clang?)
