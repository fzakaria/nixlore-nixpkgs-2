From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable2-toolchain: init at 2.5.2
Date: Fri, 06 Nov 2020 19:06:36 +0000
Message-ID: <103030.rc518948821@nixpkgs.nixlore.dev>
In-Reply-To: <103030.patch.cf20c83c4197@nixpkgs.nixlore.dev>
References: <103030@nixpkgs.nixlore.dev> <103030.patch.cf20c83c4197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103030#discussion_r518948821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/remarkable/remarkable2-toolchain/default.nix b/pkgs/development/tools/misc/remarkable/remarkable2-toolchain/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, libarchive, python3, file }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "remarkable-toolchain";
> +  version = "2.5.2";
> +
> +  src = fetchurl {
> +    url = "https://storage.googleapis.com/codex-public-bucket/codex-x86_64-cortexa7hf-neon-rm11x-toolchain-2.5.2.sh";

```suggestion
    url = "https://storage.googleapis.com/codex-public-bucket/codex-x86_64-cortexa7hf-neon-rm11x-toolchain-${version}.sh";
```
