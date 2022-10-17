From: "sr-gi" <sr-gi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add teos package (The Eye of Satoshi) with clightning watchtower plugin
Date: Mon, 17 Oct 2022 10:54:57 +0000
Message-ID: <195782.c1280672384@nixpkgs.nixlore.dev>
In-Reply-To: <195782@nixpkgs.nixlore.dev>
References: <195782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195782#issuecomment-1280672384
X-GitHub-Login: sr-gi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I must have missed something earlier. Now I can reproduce by simply running the following on an Apple Silicon hardware (Macbook Air M1):
> 
> ```
> cd rust-teos
> cargo build
> cargo test
> ```
> 
> ```
> $ cargo --version
> cargo 1.64.0 (387270bc7 2022-09-16)
> $ rustc --version
> rustc 1.64.0 (a55dd71d5 2022-09-19)
> ```

Any clue on how to run this without physically having an Apple Silicon mac? Looks like Githbub Actions do not support it yet and I don't have one myself to test it out :S
