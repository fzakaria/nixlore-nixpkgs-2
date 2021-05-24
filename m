From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsname-cni: init at 1.1.1
Date: Mon, 24 May 2021 11:50:24 +0000
Message-ID: <124251.c846990172@nixpkgs.nixlore.dev>
In-Reply-To: <124251@nixpkgs.nixlore.dev>
References: <124251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124251#issuecomment-846990172
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124251` at 2d2a884d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnsname-cni

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/dnsname-cni/default.nix:13:15:
```
   |
13 |   patches = [ ./hardcode-dnsmasq-path.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 124251` at 2d2a884d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnsname-cni

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/dnsname-cni/default.nix:13:15:
```
   |
13 |   patches = [ ./hardcode-dnsmasq-path.patch ];
   |               ^
```
