From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: 4.0.0 -> 4.0.1
Date: Sat, 12 Feb 2022 13:34:43 +0000
Message-ID: <159165.r880856414@nixpkgs.nixlore.dev>
In-Reply-To: <159165@nixpkgs.nixlore.dev>
References: <159165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159165#pullrequestreview-880856414
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 159165` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- czkawka

---

But it fails because the binary don't return the right version:
```session
$ ./results/czkawka/bin/czkawka_cli --version
czkawka 4.0.0
```
