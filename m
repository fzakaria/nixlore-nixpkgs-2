From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sat, 26 Dec 2020 20:23:04 +0000
Message-ID: <107654.rc549028002@nixpkgs.nixlore.dev>
In-Reply-To: <107654.rc549025989@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.rc549025989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549028002
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-registration/default.nix b/pkgs/servers/matrix-registration/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  # which has `matrix-registration` in its environment.
> +  passthru.alembic = alembic.overrideAttrs (old: {
> +    propagatedBuildInputs = old.propagatedBuildInputs ++ dbDrivers ++ [
> +      pkgs.matrix-registration
> +    ];
> +  });
> +
> +

I don't understand the suggestion? should I just add a newline here? or are these two suggestions rather telling me to remove newlines at these positions?
