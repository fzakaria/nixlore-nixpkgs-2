From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pegasus-frontend: init at 0-unstable-2023-05-22
Date: Sun, 18 Jun 2023 17:27:20 +0000
Message-ID: <238453.rc1233345939@nixpkgs.nixlore.dev>
In-Reply-To: <238453.patch.356e05651ad2@nixpkgs.nixlore.dev>
References: <238453@nixpkgs.nixlore.dev> <238453.patch.356e05651ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238453#discussion_r1233345939
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pegasus-frontend/default.nix b/pkgs/games/pegasus-frontend/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = with lib; {
> +    description = "A cross platform, customizable graphical frontend for launching emulators and managing your game collection.";
> +    homepage = "https://pegasus-frontend.org/";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ tengkuizdihar ];
> +    platforms = platforms.linux;
> +  };
> +}

Missing empty line.
