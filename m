From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Fri, 08 Mar 2024 02:36:55 +0000
Message-ID: <180771.c1984942760@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-1984942760
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this problem while trying to port Rust program builds for macOS to Nix: https://github.com/deltachat/deltachat-core-rust/pull/5326
Cross-compiling to Linux and even Windows from Linux works, but macOS builds are blocked by this issue.
