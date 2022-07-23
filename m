From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/k3s: add multi-node test, test basic flannel networking
Date: Sat, 23 Jul 2022 15:52:27 +0000
Message-ID: <182445.c1193146003@nixpkgs.nixlore.dev>
In-Reply-To: <182445@nixpkgs.nixlore.dev>
References: <182445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182445#issuecomment-1193146003
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've named the passthrough tests as just "single-node" and "multi-node", i.e.

```
$ nix-build -A k3s.passthru.tests.single-node
$ nix-build -A k3s.passthru.tests.multi-node
```

I think calling it like that should work!

Including `k3s` in the name again seems redundant for the passthrough tests, so it seems fine to me to leave it out in this little bit of restructuring.
