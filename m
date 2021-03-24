From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: fix missing links on darwin
Date: Wed, 24 Mar 2021 22:19:24 +0000
Message-ID: <117526.rc600911629@nixpkgs.nixlore.dev>
In-Reply-To: <117526.patch.ecc9070c1aaa@nixpkgs.nixlore.dev>
References: <117526@nixpkgs.nixlore.dev> <117526.patch.ecc9070c1aaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117526#discussion_r600911629
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zziplib/default.nix b/pkgs/development/libraries/zziplib/default.nix
> @@ -21,6 +22,22 @@ stdenv.mkDerivation rec {
>      hash = "sha256-Ht3fBgdrTm4mCi5uhgQPNtpGzADoRVOpSuGPsIS6y0Q=";
>    };
>  
> +  patches = [
> +    # apply https://github.com/gdraheim/zziplib/pull/113

Wow, that's awesome!
Is there an expectation of including it in the upstream?
