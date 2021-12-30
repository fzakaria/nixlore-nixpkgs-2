From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Thu, 30 Dec 2021 18:11:26 +0000
Message-ID: <124378.rc776824989@nixpkgs.nixlore.dev>
In-Reply-To: <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r776824989
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,70 +1,16 @@
> [...]
> -    platforms   = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
> -    maintainers = with maintainers; [ rushmorem thoughtpolice ];
> +  cockroachdb_21_1 = self.callPackage ./generic.nix {
> +    version = "21.1.7";
> +    sha256 = "1br9139glgy954zjlgznc7ss9x19ssvm8lcm7w5037k1gnhdgiha";
>    };
>  }
> +

Looks like an extra newline?
