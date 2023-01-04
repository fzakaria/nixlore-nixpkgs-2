From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] map-machine: init at unstable-2022-10-26
Date: Wed, 04 Jan 2023 18:21:15 +0000
Message-ID: <198459.rc1061766842@nixpkgs.nixlore.dev>
In-Reply-To: <198459.patch.61465bcfaf73@nixpkgs.nixlore.dev>
References: <198459@nixpkgs.nixlore.dev> <198459.patch.61465bcfaf73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198459#discussion_r1061766842
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/map-machine/default.nix b/pkgs/tools/graphics/map-machine/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "enzet";
> +    repo = pname;
> +    rev = version;
> +    sha512 = "sha512-VtdsI6ATIWoksLzUQGEVlcIjQ9ADrBQwfmUPPHI/DHRcC8yKKiiiKuSxF5mOphKIyWVCL065iMdnzRCccI8QLg==";
> +  };
> +
> +  doCheck = false;

Is it possible to enable a subset/disable some tests that would succeed?
