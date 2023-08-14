From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.5 -> 23.6
Date: Mon, 14 Aug 2023 16:27:55 +0000
Message-ID: <248592.c1677662024@nixpkgs.nixlore.dev>
In-Reply-To: <248592@nixpkgs.nixlore.dev>
References: <248592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248592#issuecomment-1677662024
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not look super-related to `psmisc` and more related to what kernel/hardware supports. If you pick the commit right before this commit, is it able to build `rng-tools` for you? Example command:

```
$ nix build github:NixOS/nixpkgs/e6e55010858023a048cf36b4dd422a483878a581#rng-tools && nix build github:NixOS/nixpkgs/e6e55010858023a048cf36b4dd422a483878a581#rng-tools --rebuild; echo $?
0
```
