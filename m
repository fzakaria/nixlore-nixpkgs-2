From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: init at 0.14.91
Date: Mon, 07 Aug 2023 20:55:13 +0000
Message-ID: <245149.rc1286376116@nixpkgs.nixlore.dev>
In-Reply-To: <245149.patch.36034191ac13@nixpkgs.nixlore.dev>
References: <245149@nixpkgs.nixlore.dev> <245149.patch.36034191ac13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245149#discussion_r1286376116
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = {
> +    description = "Project management tool for the GNOME desktop";
> +    homepage = "https://wiki.gnome.org/Apps/Planner";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ amiloradovsky ];
> +    platforms = lib.platforms.linux;
> +    # could be unix^ but the CI tests neither fail nor complete for two weeks

Let's be **bold** here:

The Darwin machines are always slow when compiling. Please put `unix` here and let's merge afterwards.
