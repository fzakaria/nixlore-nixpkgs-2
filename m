From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 17:56:49 +0000
Message-ID: <123557.rc634624220@nixpkgs.nixlore.dev>
In-Reply-To: <123557.patch.20a94472e427@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev> <123557.patch.20a94472e427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#discussion_r634624220
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -5,15 +5,15 @@
> [...]
>        }; in {
> -        sh      = fetch { file = "sh";    sha256 = "0000000000000000000000000000000000000000000000000000"; };
> -        bzip2   = fetch { file = "bzip2"; sha256 = "0000000000000000000000000000000000000000000000000000"; };
> -        mkdir   = fetch { file = "mkdir"; sha256 = "0000000000000000000000000000000000000000000000000000"; };
> -        cpio    = fetch { file = "cpio";  sha256 = "0000000000000000000000000000000000000000000000000000"; };
> -        tarball = fetch { file = "bootstrap-tools.cpio.bz2"; sha256 = "0000000000000000000000000000000000000000000000000000"; executable = false; };
> +        sh      = fetch { file = "sh";    sha256 = "17m3xrlbl99j3vm7rzz3ghb47094dyddrbvs2a6jalczvmx7spnj"; };
> +        bzip2   = fetch { file = "bzip2"; sha256 = "1khs8s5klf76plhlvlc1ma838r8pc1qigk9f5bdycwgbn0nx240q"; };

My hash doesn't match here either? 

```
[grahamc@hyperchicken:~]$ nix hash to-base32 --type sha256 8ab10f0ea5403d87c7126a172dd561a940f67a0336f71352e671f3bb2313eab0
1c7a2civpwviwr917xrn0dxgch59c7ajs5va2b3qfga0ll70zcca
```
