From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add teos package (The Eye of Satoshi) with clightning watchtower plugin
Date: Fri, 14 Oct 2022 20:50:43 +0000
Message-ID: <195782.c1279452844@nixpkgs.nixlore.dev>
In-Reply-To: <195782@nixpkgs.nixlore.dev>
References: <195782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195782#issuecomment-1279452844
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I must have missed something earlier. Now I can reproduce by simply running the following on an Apple Silicon hardware (Macbook Air M1):

```
cd rust-teos
cargo build
cargo test
```

```
$ cargo --version
cargo 1.64.0 (387270bc7 2022-09-16)
$ rustc --version
rustc 1.64.0 (a55dd71d5 2022-09-19)
```
