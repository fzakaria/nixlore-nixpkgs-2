From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rustPlatform.buildRustPackage: build auditable binaries
Date: Fri, 09 Dec 2022 21:30:53 +0000
Message-ID: <204686.rc1044856736@nixpkgs.nixlore.dev>
In-Reply-To: <204686.rc1044803926@nixpkgs.nixlore.dev>
References: <204686@nixpkgs.nixlore.dev> <204686.rc1044803926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204686#discussion_r1044856736
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -15,7 +15,7 @@
>  , rustPlatform
>  , rustc
>  , rust
> -, cargo
> +, cargo-auditable-cargo-wrapper

Making it consistent (opt-out) tree-wide would be better but I guess after `buildRustPackage` is covered there isn't that much left.

Leave it for now and we can revisit this when auditable is made the default?
