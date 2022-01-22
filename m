From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Sat, 22 Jan 2022 19:24:09 +0000
Message-ID: <151919.rc790176584@nixpkgs.nixlore.dev>
In-Reply-To: <151919.rc775006994@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev> <151919.rc775006994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#discussion_r790176584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gt/default.nix b/pkgs/os-specific/linux/gt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ bash-completion libconfig libusbgx];
> +
> +  meta = {
> +    description = "Linux command line tool for setting up USB gadgets using configfs";
> +    license = with lib.licenses; [ asl20 ];
> +    maintainers = with lib.maintainers; [ lheckemann ];
> +    platforms = lib.platforms.linux;
> +  };

> Is this an agreed-upon standard, or your personal preference?

That is the defacto standard.

> I prefer limiting the scope of withs as much as possible

That scope is really narrow. That applies to for example modules where it is often used over 100s of lines.
