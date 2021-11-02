From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefox: 93.0 -> 94.0; firefox-esr-91: 91.2.0 -> 91.3.0; firefox-esr-78: drop; thunderbird-78: drop
Date: Tue, 02 Nov 2021 13:42:46 +0000
Message-ID: <144219.c957601783@nixpkgs.nixlore.dev>
In-Reply-To: <144219@nixpkgs.nixlore.dev>
References: <144219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144219#issuecomment-957601783
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped `rust_1_45` and migrated firefox to `llvmPackages_12` (up from `llvmPackages_10`). Because

```
❯ nix-build -A rustPackages.rustc
/nix/store/xb2mi732gsbwjwj2pmpadyk0zii15g0a-rustc-1.55.0
❯ result/bin/rustc -vV
rustc 1.53.0
binary: rustc
commit-hash: unknown
commit-date: unknown
host: x86_64-unknown-linux-gnu
release: 1.53.0
LLVM version: 12.0.1
```
