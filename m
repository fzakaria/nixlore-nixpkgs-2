From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.0.0_=E2=86=92_4.0.1?=
Date: Wed, 01 Jun 2022 06:59:58 +0000
Message-ID: <175494.rc886380659@nixpkgs.nixlore.dev>
In-Reply-To: <175494.rc886336772@nixpkgs.nixlore.dev>
References: <175494@nixpkgs.nixlore.dev> <175494.rc886336772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175494#discussion_r886380659
X-GitHub-Login: toastal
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

Would be a bit difficult to build the derivation and run `result/bin/soupault` if it wasn't correct.
