From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Fri, 22 Jul 2022 13:40:58 +0000
Message-ID: <182382.rc927664084@nixpkgs.nixlore.dev>
In-Reply-To: <182382.rc927605187@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.rc927605187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r927664084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/portunus/default.nix b/pkgs/servers/portunus/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mv $out/bin/{,portunus-}server
> +  '';
> +
> +  meta = with lib; {
> +    description = "Self-contained user/group management and authentication service";
> +    homepage = "https://github.com/majewsky/portunus";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ majewsky SuperSandro2000 ];

Then I need an entry in the maintainers list from you https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L12291-L12297
