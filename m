From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Wed, 13 Apr 2022 10:21:51 +0000
Message-ID: <165484.rc849323781@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc849319549@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc849319549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r849323781
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "devitocodes";
> +    repo = "devito";
> +    rev = "v${version}";
> +    sha256 = "sha256-1yPKaVtxjeoANCUAqJYZndi9C/1BVVg5vuNNAb19zvs=";
> +  };
> +
> +  patches = [ ./clear-deps.patch ];

I see, ok then!
