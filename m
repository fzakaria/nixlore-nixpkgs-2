From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratarmount: init at 0.7.0
Date: Sat, 01 May 2021 17:34:33 +0000
Message-ID: <121412.rc624540411@nixpkgs.nixlore.dev>
In-Reply-To: <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
References: <121412@nixpkgs.nixlore.dev> <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121412#discussion_r624540411
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed-zstd/default.nix b/pkgs/development/python-modules/indexed-zstd/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  buildInputs = [ pkgs.zstd ];
> +
> +  meta = with lib; {
> +    description = "Python library to seek within compressed zstd files";
> +    homepage = "https://github.com/martinellimarco/indexed_zstd";
> +    license = licenses.mit;

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
