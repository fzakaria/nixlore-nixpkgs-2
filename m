From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1password: 1.9.1 -> 1.11.2
Date: Sun, 01 Aug 2021 16:27:25 +0000
Message-ID: <131497.rc680534355@nixpkgs.nixlore.dev>
In-Reply-To: <131497.patch.a646f0246405@nixpkgs.nixlore.dev>
References: <131497@nixpkgs.nixlore.dev> <131497.patch.a646f0246405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131497#discussion_r680534355
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -11,14 +11,14 @@ stdenv.mkDerivation rec {
> [...]
> +        "aarch64-linux" = "1gv282z49bj3ln5na4wb1z5455a64cyd54fp5i96k8shaxd0apxf";
>        }.${stdenv.hostPlatform.system};
>        stripRoot = false;
>      } else fetchurl {
> -      url = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_darwin_amd64_v${version}.pkg";
> -      sha256 = "0904wwy3wdhfvbkvpdap8141a9gqmn0dw45ikrzsqpg7pv1r2zch";
> +      url = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_apple_universal_v${version}.pkg";
> +      sha256 = "14j9071ckd7dy7b8687231rbgyxb96iwwdlpxwyngcq57vhl7n7j";

I get a different hash on darwin:
```suggestion
      sha256 = "1pqdjr6d23j9fpwgahb0s1ni1bpjv9jajs1hapgq5kdrww2w7nhm";
```
Besides that, LGTM
