From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pngloss: init at unstable-2020-11-25
Date: Wed, 29 Jun 2022 01:56:20 +0000
Message-ID: <179345.rc909131097@nixpkgs.nixlore.dev>
In-Reply-To: <179345.patch.47d35130e118@nixpkgs.nixlore.dev>
References: <179345@nixpkgs.nixlore.dev> <179345.patch.47d35130e118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179345#discussion_r909131097
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngloss/default.nix b/pkgs/tools/graphics/pngloss/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = with lib; {
> +    description = "Lossy compression of PNG images";
> +    homepage = "https://github.com/foobaz/pngloss";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ _2gn ];
> +  };
> +}

Put a blank like here in the end.

And learn to use a power tool to fix these annoyances with whitespaces.
