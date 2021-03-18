From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xedit: init at 1.2.2
Date: Thu, 18 Mar 2021 20:38:19 +0000
Message-ID: <116778.rc597225741@nixpkgs.nixlore.dev>
In-Reply-To: <116778.patch.c236b3c14ef5@nixpkgs.nixlore.dev>
References: <116778@nixpkgs.nixlore.dev> <116778.patch.c236b3c14ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116778#discussion_r597225741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xedit/default.nix b/pkgs/applications/editors/xedit/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    homepage = "https://gitlab.freedesktop.org/xorg/app/xedit";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ shamilton ];
> +    platforms = platforms.linux;
> +  };
> +}
> +
> +

please remove the 2 final new lines that are to much.
