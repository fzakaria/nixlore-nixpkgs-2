From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.14.0 -> 1.15.0
Date: Tue, 15 Feb 2022 21:57:49 +0000
Message-ID: <159866.c1040836624@nixpkgs.nixlore.dev>
In-Reply-To: <159866@nixpkgs.nixlore.dev>
References: <159866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159866#issuecomment-1040836624
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.unbound` fails for me on nixos x86_64:

```
...
resolver: must succeed: kdig +tcp example.local. AAAA @::1 +short
resolver # ;; WARNING: can't receive reply from ::1@53(TCP)
resolver # ;; ERROR: failed to query server ::1@53(TCP)
resolver: output:
Test "test that the resolver resolves on all protocols and transports" failed with error: "command `kdig +tcp example.local. AAAA @::1 +short` failed (exit code 1)"
```

(this is from a cherry-pick back to master)
