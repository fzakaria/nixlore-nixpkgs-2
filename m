From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deno no longer working on darwin due to tinycc being broken
Date: Thu, 01 Sep 2022 12:56:57 +0000
Message-ID: <181982.c1234242886@nixpkgs.nixlore.dev>
In-Reply-To: <181982@nixpkgs.nixlore.dev>
References: <181982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181982#issuecomment-1234242886
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac also worked for me on aarch64 (i used an EC2 m1 macos instance).  Unfortunately running the FFI tests requires a `libtest_ffy.dylib` to be in the `target/release` directory, which I noticed is output when running `cargo build` outside of nix.  However, on aarch64, I can't get a direct `cargo build` to succeed...
