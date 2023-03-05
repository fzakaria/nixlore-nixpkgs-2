From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udict: init at 0.1.2
Date: Sun, 05 Mar 2023 13:20:11 +0000
Message-ID: <219676.rc1125665561@nixpkgs.nixlore.dev>
In-Reply-To: <219676.rc1125652728@nixpkgs.nixlore.dev>
References: <219676@nixpkgs.nixlore.dev> <219676.rc1125652728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219676#discussion_r1125665561
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/udict/default.nix b/pkgs/tools/networking/udict/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-vcyzMw2tWil4MULEkf25S6kXzqMG6JXIx6GibxxspkY=";
> +  };
> +  
> +  cargoHash = "sha256-WI+dz7FKa3kot3gWr/JK/v6Ua/u2ioZ04Jwk8t9r1ls=";
> +
> +  cargoPatches = [
> +    # a patch file to update version of udict in lockfile

Remove this comment because it is redundant.
