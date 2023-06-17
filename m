From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add zstd support for llvm 16
Date: Sat, 17 Jun 2023 15:49:38 +0000
Message-ID: <238266.rc1233083770@nixpkgs.nixlore.dev>
In-Reply-To: <238266.r1484846591@nixpkgs.nixlore.dev>
References: <238266@nixpkgs.nixlore.dev> <238266.r1484846591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238266#discussion_r1233083770
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/lldb/default.nix b/pkgs/development/compilers/llvm/16/lldb/default.nix
> @@ -76,6 +77,7 @@ stdenv.mkDerivation (rec {
>    buildInputs = [
>      ncurses
>      zlib
> +    zstd

Ditto; is this required?

---

(as an aside I _think_ `zlib` here is redundant but it's fine; can address that in another PR)
