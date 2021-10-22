From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: init at 0.26
Date: Fri, 22 Oct 2021 08:50:05 +0000
Message-ID: <141471.rc734355016@nixpkgs.nixlore.dev>
In-Reply-To: <141471.rc730937451@nixpkgs.nixlore.dev>
References: <141471@nixpkgs.nixlore.dev> <141471.rc730937451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141471#discussion_r734355016
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "ligolang";
> +    repo = "ligo";
> +    rev = "d48098c6724bc0a62170c2f9ff73c792c71c8452";
> +    sha256 = "sha256-uu5985llYsi/9ExKZetk48FqU0sJQB1EirdT/pUw0DA=";
> +  };
> +
> +  # The build picks this up for ligo --version
> +  LIGO_VERSION=version;

I'm addressing this while upgrading to `0.27.0`
