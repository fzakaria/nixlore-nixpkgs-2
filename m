From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: frontend: replace vendor download with wasm build from source
Date: Thu, 11 May 2023 15:54:57 +0000
Message-ID: <231272.rc1191391032@nixpkgs.nixlore.dev>
In-Reply-To: <231272.rc1191336236@nixpkgs.nixlore.dev>
References: <231272@nixpkgs.nixlore.dev> <231272.rc1191336236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231272#discussion_r1191391032
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -1,68 +1,115 @@
> [...]
>  , lldap
>  , nixosTests
>  , rustPlatform
> +, wasm-pack
> +, wasm-bindgen-cli
> +, binaryen
> +, which
>  }:

not a fan, but at least it's an objective rule, so ... yeah
