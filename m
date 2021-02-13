From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.49.0 -> 1.50.0
Date: Sat, 13 Feb 2021 05:25:10 +0000
Message-ID: <112792.rc575623351@nixpkgs.nixlore.dev>
In-Reply-To: <112792.rc575563301@nixpkgs.nixlore.dev>
References: <112792@nixpkgs.nixlore.dev> <112792.rc575563301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112792#discussion_r575623351
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10715,14 +10715,14 @@ in
>    rust_1_45 = callPackage ../development/compilers/rust/1_45.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
>    };
> -  rust_1_49 = callPackage ../development/compilers/rust/1_49.nix {
> +  rust_1_50 = callPackage ../development/compilers/rust/1_50.nix {

> > Firefox no longer builds on this branch:
> > ```
> > 
> > error: failed to parse manifest at `/build/firefox-85.0.1/Cargo.toml`
> > 
> > 
> > 
> > Caused by:
> > 
> >   dependency (nix) specification is ambiguous. Only one of `branch`, `tag` or `rev` is allowed.
> > ```
> 
> Sounds like that's a breaking change from cargo 1.50.0. what should we do about it? Wait for a new Firefox, or patch the Firefox cargo toml/lock

Either patch it or keep an old version around for firefox.
