From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Fri, 22 Jan 2021 15:21:56 +0000
Message-ID: <110270.rc562705064@nixpkgs.nixlore.dev>
In-Reply-To: <110270.patch.345145db4121@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev> <110270.patch.345145db4121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#discussion_r562705064
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-cgit.nix b/nixos/tests/nginx-cgit.nix
> @@ -0,0 +1,94 @@
> +# nix-build test.nix -A driver
> +# ./result/bin/nixos-test-driver
> +# >>> test_script()
> +{
> +  "http-clone" = import <nixpkgs/nixos/tests/make-test-python.nix> ({ lib, ... }: {

```suggestion
  "http-clone" = import ./make-test-python.nix ({ lib, ... }: {
```
