From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaytools: init at 0.1.0
Date: Fri, 18 Feb 2022 23:52:42 +0000
Message-ID: <160084.rc810405793@nixpkgs.nixlore.dev>
In-Reply-To: <160084.rc806395326@nixpkgs.nixlore.dev>
References: <160084@nixpkgs.nixlore.dev> <160084.rc806395326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160084#discussion_r810405793
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaytools/default.nix b/pkgs/tools/wayland/swaytools/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  passthru.updateScript = ./update.py;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tmccombs/swaytools";
> +    description = "Collection of simple tools for sway (and i3)";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ atila ];
> +    platforms = platforms.all;

Done sir!
