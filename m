From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Mon, 11 Apr 2022 22:42:01 +0000
Message-ID: <168199.rc847797348@nixpkgs.nixlore.dev>
In-Reply-To: <168199.patch.9d46a1025a36@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev> <168199.patch.9d46a1025a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#discussion_r847797348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-files/powerpc64le.nix b/pkgs/stdenv/linux/bootstrap-files/powerpc64le.nix
> @@ -0,0 +1,25 @@
> [...]
> +#   /nix/store/gj272sd56gsj6qpyzh4njpfzwdhviliz-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu.drv
> +#
> +# and then built:
> +#
> +#   /nix/store/n81pljbd8m0xgypm84krc2bnvqgjrfxx-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu
> +#
> +{
> +  busybox        = import <nix/fetchurl.nix> {

```suggestion
  busybox = import <nix/fetchurl.nix> {
```
