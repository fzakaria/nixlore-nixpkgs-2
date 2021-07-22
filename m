From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bic: init at 1.0.0
Date: Thu, 22 Jul 2021 20:46:08 +0000
Message-ID: <129678.rc675150681@nixpkgs.nixlore.dev>
In-Reply-To: <129678.rc673521399@nixpkgs.nixlore.dev>
References: <129678@nixpkgs.nixlore.dev> <129678.rc673521399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129678#discussion_r675150681
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bic/default.nix b/pkgs/development/interpreters/bic/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    flex
> +  ];
> +
> +  meta = with lib; {
> +    description = "A C interpreter and API explorer";
> +    longDescription = ''
> +    bic This a project that allows developers to explore and test C-APIs using a
> +    read eval print loop, also known as a REPL.

Thanks for the comment.  Fixed.
