From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 14 Sep 2023 16:23:17 +0000
Message-ID: <255023.rc1326219536@nixpkgs.nixlore.dev>
In-Reply-To: <255023.patch.025869fa6d94@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.patch.025869fa6d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1326219536
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale-nginx-auth/package.nix b/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "tailscale";
> +    repo = "tailscale";
> +    rev = "v${version}";
> +    hash = "sha256-5Usi7W4y6JniyxBIfQid1XjDIZRS5oIw+KUMMiFRBwk=";
> +  };
> +  vendorHash = "sha256-Fr4VZcKrXnT1PZuEG110KBefjcZzRsQRBSvByELKAy4=";
> +
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [ makeWrapper ];

Remove this, makeWrapper not needed
