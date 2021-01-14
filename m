From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: 4.0.2 -> 4.0.6, add update script
Date: Thu, 14 Jan 2021 20:02:13 +0000
Message-ID: <108969.c760443853@nixpkgs.nixlore.dev>
In-Reply-To: <108969@nixpkgs.nixlore.dev>
References: <108969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108969#issuecomment-760443853
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready for full review.

`ib-controller` builds fine if you have the unfree `/nix/store/g51h2dcwsmb5mahx6h6z7bvbj45n7ijy-jdk-8u271-linux-x64.tar.gz` in store.
```
$ nix run nixpkgs#nixpkgs-review pr 108969
[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/108969

3 packages built:
ib-controller run-scaled xpra
