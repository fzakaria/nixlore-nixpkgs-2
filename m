From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: init at 2.0
Date: Fri, 20 Aug 2021 10:55:41 +0000
Message-ID: <134910.rc692856709@nixpkgs.nixlore.dev>
In-Reply-To: <134910.patch.1387ce732dd4@nixpkgs.nixlore.dev>
References: <134910@nixpkgs.nixlore.dev> <134910.patch.1387ce732dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134910#discussion_r692856709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    doxygen
> +    flex
> +    git
> +    swig4
> +  ];
> +
> +  buildInputs = [
> +    boost172

Can we use boost17X?
