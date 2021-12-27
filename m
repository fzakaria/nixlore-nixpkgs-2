From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: 0.8.14 -> 0.9.6
Date: Mon, 27 Dec 2021 16:23:23 +0000
Message-ID: <152320.rc775565273@nixpkgs.nixlore.dev>
In-Reply-To: <152320.rc775377822@nixpkgs.nixlore.dev>
References: <152320@nixpkgs.nixlore.dev> <152320.rc775377822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152320#discussion_r775565273
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-spellcheck/default.nix b/pkgs/development/tools/rust/cargo-spellcheck/default.nix
> @@ -8,23 +8,25 @@
> [...]
>  
>    buildInputs = lib.optional stdenv.isDarwin Security;
>  
>    LIBCLANG_PATH = "${libclang.lib}/lib";
>  
>    checkFlags = [
>      "--skip checker::hunspell::tests::hunspell_binding_is_sane"
> +    # requires write access to home directory

I did not know that was an option, thank you!  Fixed.
