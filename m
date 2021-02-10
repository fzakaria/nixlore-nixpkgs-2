From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] mumble: 1.3.3 -> 1.3.4
Date: Wed, 10 Feb 2021 08:36:58 +0000
Message-ID: <112624.c776537979@nixpkgs.nixlore.dev>
In-Reply-To: <112624@nixpkgs.nixlore.dev>
References: <112624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112624#issuecomment-776537979
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the tagged commit might've been adjusted, since https://logs.nix.ci/?key=nixos/nixpkgs.112624&attempt_id=9fa09a89-7bcd-4d57-b929-4bdb620b248f is showing a hash mismatch:

```
hash mismatch in fixed-output derivation '/nix/store/bq62a2rrp4sxpviajd5nv4fwy3s5979k-source':
  wanted: sha256:0sc3wv2lqgk62wyy7gqs87kg79v3lambh0h7wpg5x1vfvsh0c6jf
  got:    sha256:1s36jgf820csf3gwy6yafy9w6v4q3pl5cg71g56l4nr92i52yfly
```

@ofborg eval
