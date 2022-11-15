From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scryer-prolog: 0.9.0 -> 0.9.1
Date: Tue, 15 Nov 2022 21:07:41 +0000
Message-ID: <201054.rc1023259208@nixpkgs.nixlore.dev>
In-Reply-To: <201054.rc1023248176@nixpkgs.nixlore.dev>
References: <201054@nixpkgs.nixlore.dev> <201054.rc1023248176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201054#discussion_r1023259208
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scryer-prolog/cargo.patch b/pkgs/development/compilers/scryer-prolog/cargo.patch
> @@ -1,66 +1,24 @@
> [...]
>  --- a/Cargo.toml
>  +++ b/Cargo.toml
> -@@ -55,7 +55,7 @@ ring = "0.16.13"
> - ripemd160 = "0.8.0"
> - sha3 = "0.8.2"
> - blake2 = "0.8.1"
> --openssl = { version = "0.10.29", features = ["vendored"] }
> -+openssl = { version = "0.10.29" }

The patch was regenerated, and this is the diff between the last patch and the current. All of these lines here are being removed from the patch, so the additon and the removal of openssl are both being removed from the patch, and there is no reference to openssl in the Cargo.toml resulting patch file with the diff applied.
