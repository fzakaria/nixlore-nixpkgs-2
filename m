From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geckodriver: 0.26.0 -> 0.29.1
Date: Sun, 11 Apr 2021 17:41:54 +0000
Message-ID: <119164.c817344401@nixpkgs.nixlore.dev>
In-Reply-To: <119164@nixpkgs.nixlore.dev>
References: <119164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119164#issuecomment-817344401
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really not sure why this works locally for me but gets a hash mismatch on the Cargo build in CI.

```
hash mismatch in fixed-output derivation '/nix/store/gjzq1djpxxvl0l737cshglpkkl3af48i-geckodriver-0.29.1-vendor.tar.gz':
  wanted: sha256:1fxm4jgg95igqadi97dzhrw7bhi5hfh7ww81c3z4yk0lznbzv6mx
  got:    sha256:1vajlcpyk77v6nvhs737yi8hs7ids9kz0sbwy29rm1vmmfjp2b27
```
