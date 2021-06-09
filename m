From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usql: init at 0.9.1
Date: Wed, 09 Jun 2021 13:30:34 +0000
Message-ID: <126207.rc648303574@nixpkgs.nixlore.dev>
In-Reply-To: <126207.rc648209836@nixpkgs.nixlore.dev>
References: <126207@nixpkgs.nixlore.dev> <126207.rc648209836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126207#discussion_r648303574
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/usql/default.nix b/pkgs/applications/misc/usql/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    description = "Universal command-line interface for SQL databases";
> +    homepage = "https://github.com/xo/usql";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ georgyo ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +  };
> +
> +}

It does not build on aarch64 and I could not make it work. Updated platforms to properly reflect that.
