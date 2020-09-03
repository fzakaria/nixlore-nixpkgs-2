From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreplay: init at 1.1.0
Date: Thu, 03 Sep 2020 00:31:11 +0000
Message-ID: <96728.rc482616512@nixpkgs.nixlore.dev>
In-Reply-To: <96728.patch.2cdb503d8134@nixpkgs.nixlore.dev>
References: <96728@nixpkgs.nixlore.dev> <96728.patch.2cdb503d8134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96728#discussion_r482616512
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goreplay/default.nix b/pkgs/tools/networking/goreplay/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchgit {
> +    inherit rev;
> +    url = "https://github.com/buger/goreplay.git";
> +    sha256 = "07nsrx5hwmk6l8bqp48gqk40i9bxf0g4fbmpqbngx6j5f7lpbk2n";
> +  };
> +
> +  goDeps = ./deps.nix;

This isn't needed and the deps.nix file can be removed.
