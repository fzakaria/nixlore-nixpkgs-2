From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust: bindgen fixes
Date: Wed, 06 Apr 2022 09:17:58 +0000
Message-ID: <167499.rc843704970@nixpkgs.nixlore.dev>
In-Reply-To: <167499.rc843684018@nixpkgs.nixlore.dev>
References: <167499@nixpkgs.nixlore.dev> <167499.rc843684018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167499#discussion_r843704970
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
> @@ -21,6 +21,8 @@ rustPlatform.buildRustPackage rec {
>    CFG_RELEASE = rustPlatform.rust.rustc.version;
>    CFG_RELEASE_CHANNEL = "stable";
>  
> +  patches = [ ./rustfmt-fix-self-tests.patch ];

It's a pretty basic change. I'm not sure its worth the effort to do that. Committing it is fine IMO
