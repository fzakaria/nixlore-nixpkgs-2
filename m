From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] wolfssl: add patch for CVE-2023-3724
Date: Tue, 08 Aug 2023 19:27:58 +0000
Message-ID: <246451.rc1287567711@nixpkgs.nixlore.dev>
In-Reply-To: <246451.patch.13079f1cf1af@nixpkgs.nixlore.dev>
References: <246451@nixpkgs.nixlore.dev> <246451.patch.13079f1cf1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246451#discussion_r1287567711
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , stdenv
>  , fetchFromGitHub
> +, fetchpatch

Not used?
