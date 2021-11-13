From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] droopy: Fix Python 3.9 compatiblity
Date: Sat, 13 Nov 2021 01:29:03 +0000
Message-ID: <145702.rc748663296@nixpkgs.nixlore.dev>
In-Reply-To: <145702.patch.0c2057929358@nixpkgs.nixlore.dev>
References: <145702@nixpkgs.nixlore.dev> <145702.patch.0c2057929358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145702#discussion_r748663296
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/droopy/default.nix b/pkgs/applications/networking/droopy/default.nix
> @@ -18,6 +18,10 @@ stdenv.mkDerivation {
>        url = "https://patch-diff.githubusercontent.com/raw/stackp/Droopy/pull/30.patch";
>        sha256 = "Y6jBraKvVQAiScbvLwezSKeWY3vaAbhaNXEGNaItigQ=";
>      })
> +    (pkgs.fetchpatch {

This should simply be `fetchpatch`.
