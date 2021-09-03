From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libspng: init at 0.7.0-rc3
Date: Fri, 03 Sep 2021 11:11:17 +0000
Message-ID: <136274.rc701806918@nixpkgs.nixlore.dev>
In-Reply-To: <136274.rc701755325@nixpkgs.nixlore.dev>
References: <136274@nixpkgs.nixlore.dev> <136274.rc701755325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136274#discussion_r701806918
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspng/default.nix b/pkgs/development/libraries/libspng/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0n91mr06sr34cqq91738251iaw21h5c4jgjpn0kqfx69ywxcl9fj";
> +  };
> +
> +  buildInputs = [ zlib ];
> +  nativeBuildInputs = [ ninja meson ];
> +

Does it even say anything in the logs ?
It should say that it's not checking.
Otherwise, you can try the `doCheck = true;`
If the checkPhase doesn't run then, it should say at least why in the logs.
