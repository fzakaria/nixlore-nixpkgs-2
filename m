From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Wed, 02 Jun 2021 20:59:14 +0000
Message-ID: <123986.rc644316131@nixpkgs.nixlore.dev>
In-Reply-To: <123986.rc644003762@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.rc644003762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r644316131
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ocamlPackages.toml
> +    ocamlPackages.cohttp-lwt-unix
> +    ocamlPackages.opium
> +    ocamlPackages.textutils
> +    ocamlPackages.jst-config
> +    ocamlPackages.parany
> +    combyKernel
> +  ];

I’ve added the dependencies to the inputs. Maybe some of them are runtime dependencies and the program would crash under certain circumstances if they’re not included?
