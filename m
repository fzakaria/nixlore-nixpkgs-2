From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multus-cni: init at 3.7.1
Date: Sat, 08 May 2021 07:24:24 +0000
Message-ID: <122157.c835169478@nixpkgs.nixlore.dev>
In-Reply-To: <122157@nixpkgs.nixlore.dev>
References: <122157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122157#issuecomment-835169478
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122157` at 9c3b51ea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- multus-cni

  1 suggestion:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/networking/cluster/multus-cni/default.nix:30:16:
```
   |
30 |     homepage = https://github.com/k8snetworkplumbingwg/multus-cni;
   |                ^
```
--------

Result of `nixpkgs-review pr 122157` at 9c3b51ea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- multus-cni

  1 suggestion:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/networking/cluster/multus-cni/default.nix:30:16:
```
   |
30 |     homepage = https://github.com/k8snetworkplumbingwg/multus-cni;
   |                ^
```
