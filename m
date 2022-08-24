From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cg3: init at version 1.3.7
Date: Wed, 24 Aug 2022 10:03:05 +0000
Message-ID: <188011.rc953603273@nixpkgs.nixlore.dev>
In-Reply-To: <188011.rc953469353@nixpkgs.nixlore.dev>
References: <188011@nixpkgs.nixlore.dev> <188011.rc953469353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188011#discussion_r953603273
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cg3/default.nix b/pkgs/development/interpreters/cg3/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    maintainers = [ lib.maintainers.unhammer ];
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.all;
> +  };
> +};
> +
> +in
> +  cg3

Apologies, I did not notice. That is indeed the way it's used in other packages.
