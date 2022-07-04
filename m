From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 19:59:43 +0000
Message-ID: <174634.rc913248547@nixpkgs.nixlore.dev>
In-Reply-To: <174634.patch.1607621a5a82@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev> <174634.patch.1607621a5a82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913248547
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tagainijisho/default.nix b/pkgs/applications/office/tagainijisho/default.nix
> @@ -1,16 +1,45 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-EDGWpJ80xQ9436RPK7tQ3iY3eE1NfSuxEt40bZlMtoc=";
>    };
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ qt4 sqlite ];
> +  buildInputs = [ qtbase qttools sqlite ];

Most probably `qttools` should be in `nativeBuildInputs`.
