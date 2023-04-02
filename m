From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: add cran mirrors
Date: Sun, 02 Apr 2023 22:32:51 +0000
Message-ID: <222993.c1493455852@nixpkgs.nixlore.dev>
In-Reply-To: <222993@nixpkgs.nixlore.dev>
References: <222993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222993#issuecomment-1493455852
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, there's some other issue as the hashes seem to have changed:

```
error: hash mismatch in fixed-output derivation '/nix/store/kz9nbn09d3l9cmrnpwmv5x9ajvi6g5wb-gtable_0.3.1.tar.gz.drv':
         specified: sha256-i9YsVyLVGIkU1mfKurEpkcVV9lf09c57VHVxrjrsfLU=
            got:    sha256-p/i84nvUawlJkae3ux5K0kGxzM8UBu8/g0d2KhfUjEs=
```

Rebasing against current master doesn't help, and it doesn't seem possible to be this patch, so posit switch might be the cause? I'd like to figure this out before merging this.
