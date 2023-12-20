From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Wed, 20 Dec 2023 17:23:59 +0000
Message-ID: <254845.rc1432991587@nixpkgs.nixlore.dev>
In-Reply-To: <254845.rc1429869944@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev> <254845.rc1429869944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#discussion_r1432991587
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/ssl/default.nix b/pkgs/os-specific/linux/sgx/ssl/default.nix
> @@ -1,44 +1,39 @@
> [...]
> +stdenv.mkDerivation {
>    pname = "sgx-ssl" + lib.optionalString debug "-debug";
>    version = "${sgxVersion}_${opensslVersion}";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
>      repo = "intel-sgx-ssl";
>      rev = "lin_${sgxVersion}_${opensslVersion}";

Good catch! I'll take a look at this in a follow-up PR 👍
