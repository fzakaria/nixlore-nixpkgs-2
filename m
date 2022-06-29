From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wipefreespace: new package
Date: Wed, 29 Jun 2022 20:04:53 +0000
Message-ID: <179598.rc910368165@nixpkgs.nixlore.dev>
In-Reply-To: <179598.patch.cfd068cb76bc@nixpkgs.nixlore.dev>
References: <179598@nixpkgs.nixlore.dev> <179598.patch.cfd068cb76bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179598#discussion_r910368165
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/wipefreespace/default.nix b/pkgs/tools/filesystems/wipefreespace/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, reiserfsprogs
> +, reiser4progs
> +, jfsutils
> +, libuuid
> +, texinfo
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation rec {
```
redundant and causes tooling (`nixpkgs-hammering`) to complain
