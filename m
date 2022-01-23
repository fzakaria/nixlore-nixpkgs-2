From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Sun, 23 Jan 2022 21:07:41 +0000
Message-ID: <151919.rc790331207@nixpkgs.nixlore.dev>
In-Reply-To: <151919.rc775006994@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev> <151919.rc775006994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#discussion_r790331207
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

Counting with grep does not proof anything because not everything is updated immediately.  For example the pname+version conversion is ongoing for years.

It doesn't really matter if meta uses with lib or not for me.
