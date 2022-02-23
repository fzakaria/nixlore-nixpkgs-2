From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Wed, 23 Feb 2022 00:01:05 +0000
Message-ID: <161221.rc812460705@nixpkgs.nixlore.dev>
In-Reply-To: <161221.r890493938@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.r890493938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r812460705
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    url = "https://assets.unigine.com/d/Unigine_Heaven-${version}.run";
> +    sha256 = "19rndwwxnb9k2nw9h004hyrmr419471s0fp25yzvvc6rkd521c0v";
> +  };
> +
> +  unpackPhase = "true";
> +
> +  opl = openal; #need for wrapProgram
> +  lgl = libGL;

Remove these two variables, they are not needed.
