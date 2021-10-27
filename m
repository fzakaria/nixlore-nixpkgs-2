From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides: some more crates
Date: Wed, 27 Oct 2021 14:18:21 +0000
Message-ID: <143162.rc737518173@nixpkgs.nixlore.dev>
In-Reply-To: <143162.patch.5733c8245097@nixpkgs.nixlore.dev>
References: <143162@nixpkgs.nixlore.dev> <143162.patch.5733c8245097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143162#discussion_r737518173
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -3,6 +3,7 @@
>  , pkg-config
>  , curl
>  , darwin
> +, libiconv

I don't think you are using this. (it's in the global overrides anyway, so definitely not needed).
