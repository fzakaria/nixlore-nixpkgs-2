From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flasm: init at 1.64
Date: Tue, 27 Oct 2020 15:40:44 +0000
Message-ID: <101828.rc512802244@nixpkgs.nixlore.dev>
In-Reply-To: <101828.rc512787409@nixpkgs.nixlore.dev>
References: <101828@nixpkgs.nixlore.dev> <101828.rc512787409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101828#discussion_r512802244
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flasm/default.nix b/pkgs/development/compilers/flasm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  unpackPhase = ''
> +    unzip $src -d src
> +    cd src
> +  '';
> +
> +  # Make build reproducible

When I build it locally it seems to use the current date though, is it because I'm not sandboxing?
