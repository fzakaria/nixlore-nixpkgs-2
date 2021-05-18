From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 17:56:14 +0000
Message-ID: <123557.rc634623866@nixpkgs.nixlore.dev>
In-Reply-To: <123557.patch.20a94472e427@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev> <123557.patch.20a94472e427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#discussion_r634623866
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -5,15 +5,15 @@
> [...]
>          inherit sha256 executable;
>        }; in {
> -        sh      = fetch { file = "sh";    sha256 = "0000000000000000000000000000000000000000000000000000"; };
> -        bzip2   = fetch { file = "bzip2"; sha256 = "0000000000000000000000000000000000000000000000000000"; };
> -        mkdir   = fetch { file = "mkdir"; sha256 = "0000000000000000000000000000000000000000000000000000"; };
> -        cpio    = fetch { file = "cpio";  sha256 = "0000000000000000000000000000000000000000000000000000"; };
> -        tarball = fetch { file = "bootstrap-tools.cpio.bz2"; sha256 = "0000000000000000000000000000000000000000000000000000"; executable = false; };
> +        sh      = fetch { file = "sh";    sha256 = "17m3xrlbl99j3vm7rzz3ghb47094dyddrbvs2a6jalczvmx7spnj"; };

My hash doesnt' match?

```
[grahamc@hyperchicken:~]$ nix hash to-base32 --type sha256 b4bb70d824de3c7c95d3d187479d092fda9fcec1a963a1a38ea6d0dcc978588c
132qg34xrl56isis2qx9q779znig16flg1yisfapqg6y4kc71fxl
```
