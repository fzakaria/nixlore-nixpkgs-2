From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.0.0_=E2=86=92_4.0.1?=
Date: Wed, 01 Jun 2022 10:32:32 +0000
Message-ID: <175494.rc886649578@nixpkgs.nixlore.dev>
In-Reply-To: <175494.rc886336772@nixpkgs.nixlore.dev>
References: <175494@nixpkgs.nixlore.dev> <175494.rc886336772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175494#discussion_r886649578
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

It seems the owner pushed over the tag to get the CHANGELOG included after I asked if the project could get one so I could fill out that part of the metadata. It wasn't long after the release or my request so I assume it was to not bother releasing a new patch version with zero code changes.
