From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: 2.3.1 -> 2.4.0
Date: Sun, 10 Jan 2021 11:09:05 +0000
Message-ID: <108825.rc554550979@nixpkgs.nixlore.dev>
In-Reply-To: <108825.patch.6769eca5aa23@nixpkgs.nixlore.dev>
References: <108825@nixpkgs.nixlore.dev> <108825.patch.6769eca5aa23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108825#discussion_r554550979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openjpeg/2.x.nix b/pkgs/development/libraries/openjpeg/2.x.nix
> @@ -14,24 +14,8 @@ callPackage ./generic.nix (args // rec {
> [...]
> -      name = "CVE-2020-6851.patch";
> -      sha256 = "1lfwlzqxb69cwzjp8v9lijz4c2qhf3b8m6sq1khipqlgrb3l58xw";
> -    })
> -    (fetchpatch {
> -      url = "https://github.com/uclouvain/openjpeg/commit/05f9b91e60debda0e83977e5e63b2e66486f7074.patch";
> -      name = "CVE-2020-8112.patch";
> -      sha256 = "16kykc8wbq9kx9w9kkf3i7snak82m184qrl9bpxvkjl7h0n9aw49";
> +      url = "https://patch-diff.githubusercontent.com/raw/uclouvain/openjpeg/pull/1321.patch";

Noticed that to late but we do not want to fetch PRs but commits because PRs can easily change.
