From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 1.9.5 -> 1.9.6
Date: Thu, 29 Apr 2021 15:40:37 +0000
Message-ID: <121165.c829346585@nixpkgs.nixlore.dev>
In-Reply-To: <121165@nixpkgs.nixlore.dev>
References: <121165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121165#issuecomment-829346585
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121165` at 42e0b26e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kea

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '@(sysconfdir)@' doesn't match anything in file './src/bin/keactrl/Makefile.am'
Near pkgs/tools/networking/kea/default.nix:54:0:
```
   |
54 |     description = "High-performance, extensible DHCP server by ISC";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/kea/default.nix:22:15:
```
   |
22 |   patches = [ ./dont-create-var.patch ];
   |               ^
```
