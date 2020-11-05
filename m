From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.12.0 -> 1.0.0-alpha
Date: Thu, 05 Nov 2020 23:27:10 +0000
Message-ID: <102968.rc518432077@nixpkgs.nixlore.dev>
In-Reply-To: <102968.rc518422899@nixpkgs.nixlore.dev>
References: <102968@nixpkgs.nixlore.dev> <102968.rc518422899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102968#discussion_r518432077
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/anu/default.nix b/pkgs/applications/version-management/anu/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, clang
> +, libclang
> +, libsodium
> +, openssl
> +, xxHash
> +, zstd
> +, CoreServices
> +, Security

Isn't `stdenv.lib.optionals stdenv.isDarwin [ CoreServices Security ]` sufficient? There are some similar instances in nixpkgs. I'd like to hear from experts whether this is idiomatic or not too, though.
