From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.0.0_=E2=86=92_4.0.1?=
Date: Wed, 01 Jun 2022 07:49:20 +0000
Message-ID: <175494.rc886421085@nixpkgs.nixlore.dev>
In-Reply-To: <175494.rc886336772@nixpkgs.nixlore.dev>
References: <175494@nixpkgs.nixlore.dev> <175494.rc886336772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175494#discussion_r886421085
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -16,7 +16,7 @@ ocamlPackages.buildDunePackage rec {
>      owner = "PataphysicalSociety";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-txNKAZMd3LReFoAtf6iaoDF+Ku3IUNDzBWUqGC2ePKw=";
> +    sha256 = "sha256-aFvnq+taLUFKYnO4SQT6TGH5lEDAHlMqNmtdLwFpkj4=";

It’s also my opinion. I do not doubt that you’ve witnessed a state of the Universe in which this hash was correct. But I humbly suggest that something unexpected may have happened, leading to the following kind of error:

> unpacking source archive /private/tmp/nix-build-source.drv-0/4.0.1.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/68f7yq4kj59sd8mp76rjngh6jkxmxqlm-source.drv':
         specified: sha256-aFvnq+taLUFKYnO4SQT6TGH5lEDAHlMqNmtdLwFpkj4=
            got:    sha256-Ojsup/BgXsqhRUsU6JevvuLnMtVs2Kd5kTeDvVO5BOk=

This is why I ask; and maybe, it would prove useful if you take the time to double-check that the hash in your commit is indeed what you want to add into `nixpkgs`.

Thanks for your contribution.
