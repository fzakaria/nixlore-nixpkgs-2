From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html5validator: init at 0.3.3
Date: Fri, 12 Jun 2020 17:26:42 +0000
Message-ID: <90190.rc439550803@nixpkgs.nixlore.dev>
In-Reply-To: <90190.rc439540309@nixpkgs.nixlore.dev>
References: <90190@nixpkgs.nixlore.dev> <90190.rc439540309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90190#discussion_r439550803
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/html5validator/default.nix b/pkgs/applications/misc/html5validator/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Command line tool that tests files for HTML5 validity";
> +    license = licenses.mit;
> +    maintainers = [maintainers.phunehehe];
> +  };
> +}

applied
