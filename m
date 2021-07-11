From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsrecon: 0.9.1 -> 0.10.1
Date: Sun, 11 Jul 2021 03:33:19 +0000
Message-ID: <129889.c877735645@nixpkgs.nixlore.dev>
In-Reply-To: <129889@nixpkgs.nixlore.dev>
References: <129889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129889#issuecomment-877735645
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129889` at e9a2fe1f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnsrecon

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '1.0.0' doesn't match anything in file 'dnsrecon.py'
Near pkgs/tools/security/dnsrecon/default.nix:41:0:
```
   |
41 |     description = "DNS Enumeration Script";
   | ^
```
--------

Result of `nixpkgs-review pr 129889` at e9a2fe1f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnsrecon

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '1.0.0' doesn't match anything in file 'dnsrecon.py'
Near pkgs/tools/security/dnsrecon/default.nix:41:0:
```
   |
41 |     description = "DNS Enumeration Script";
   | ^
```
