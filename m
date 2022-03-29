From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent `Killed: 9` with rust on M1 Mac
Date: Tue, 29 Mar 2022 13:47:03 +0000
Message-ID: <162795.c1081894251@nixpkgs.nixlore.dev>
In-Reply-To: <162795@nixpkgs.nixlore.dev>
References: <162795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162795#issuecomment-1081894251
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I wasn't persistent enough. I did think about scripting it, but didn't follow through.

Using your little script, I was also able to reproduce the error after 843 times...

```
Hello, 843!
Updated 1 path from the index
   Compiling killed-9-example v0.1.0 (/Users/adrian/github.com/killed-9-example)
    Finished dev [unoptimized + debuginfo] target(s) in 0.17s
     Running `target/debug/killed-9-example`
Killed: 9
```

It seems unlikely that this is a problem with Nix though.

Installing cargo etc. using an alternative mechanism, then running the same repeated test would find out. Because if it happens using a different installation mechanism, it can't be anything to do with Nix.
