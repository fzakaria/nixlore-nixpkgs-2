From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia=5Fx11:_470.94_=E2=86=92_470.103.01?=
Date: Wed, 30 Mar 2022 00:58:46 +0000
Message-ID: <166065.rc838022744@nixpkgs.nixlore.dev>
In-Reply-To: <166065.rc837999251@nixpkgs.nixlore.dev>
References: <166065@nixpkgs.nixlore.dev> <166065.rc837999251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166065#discussion_r838022744
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -54,9 +54,9 @@ rec {
> [...]
>    legacy_470 = generic {
> -      version = "470.94";
> -      sha256_64bit = "lYWqKTMOutm98izjyiusICbIWpoy8D18WfcUp3mFAOs=";
> -      settingsSha256 = "blJNKuFu/Th/ceexkKhTH/eYk8miUlTT+ESrcIyJNn0=";
> +      version = "470.103.01";
> +      sha256_64bit = "VsIwn4nCE0Y7DEY2D3siddc3HTxyevP+3IjElu3Ih6U=";
> +      settingsSha256 = "Roc2OFSNEnIGLVwP0D9f8vFTf5v3KkL99S0mZBWN7s0=";
>        persistencedSha256 = "xnccQ/EgafwnReBlk5Y7iClAj4hwXyFq9gUmwqyEuwE=";

```
error: hash mismatch in fixed-output derivation '/nix/store/0c371867gdsqrix0igqw05ims9fg99j3-source.drv':
         specified: sha256-xnccQ/EgafwnReBlk5Y7iClAj4hwXyFq9gUmwqyEuwE=
            got:    sha256-AVI0j2bpfMCMBTKuQp+BoCewaXIW3Xt4NnV1fjAHOr0=
```
