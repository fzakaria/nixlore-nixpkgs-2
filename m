From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Tue, 02 Aug 2022 14:33:11 +0000
Message-ID: <184488.rc935673617@nixpkgs.nixlore.dev>
In-Reply-To: <184488.patch.1d8269b74bf7@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev> <184488.patch.1d8269b74bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#discussion_r935673617
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    fetchSubmodules = true;
> +    owner = "WerWolv";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-SFv5ulyjm5Yf+3Gpx+A74so2YClCJx1sx0LE5fh5eG4=";
> +  };
> +
> +  nativeBuildInputs = [ cmake llvm python3 perl pkg-config xlibsWrapper ];

Are perl and xlib really necessary? After removing them, I can build and run this package as well.
