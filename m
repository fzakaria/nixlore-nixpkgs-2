From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Durus
Date: Wed, 27 Apr 2022 14:40:44 +0000
Message-ID: <170627.rc859886475@nixpkgs.nixlore.dev>
In-Reply-To: <170627.rc859865060@nixpkgs.nixlore.dev>
References: <170627@nixpkgs.nixlore.dev> <170627.rc859865060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170627#discussion_r859886475
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/durus/default.nix b/pkgs/development/python-modules/durus/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256:1kjiyfv5cb36g563bawj9hx563r3shhmcq77flkqb93b80qvkbqv";
> +  };
> +
> +  nativeBuildInputs = [ ];
> +  buildInputs = [  ];
> +
> +  doCheck = false;

added a comment explaining why tests are ommited.
