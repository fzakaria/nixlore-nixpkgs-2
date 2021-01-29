From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpop: 1.4.11 -> 1.4.12
Date: Fri, 29 Jan 2021 23:01:35 +0000
Message-ID: <110082.r579675854@nixpkgs.nixlore.dev>
In-Reply-To: <110082@nixpkgs.nixlore.dev>
References: <110082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110082#pullrequestreview-579675854
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/110082#issuecomment-770094528)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-110082]$ ./results/mpop/bin/mpop --version
mpop version 1.4.12
Platform: x86_64-pc-linux-gnu
TLS/SSL library: GnuTLS
Authentication library: built-in
Supported authentication methods:
user plain external apop cram-md5 login oauthbearer xoauth2 
IDN support: disabled
NLS: enabled, LOCALEDIR is /nix/store/5qx96644cc1ga7vzy29mfaghw4xv0ch3-mpop-1.4.12/share/locale
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
