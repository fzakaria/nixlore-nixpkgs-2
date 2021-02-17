From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pragha: init at 1.3.4
Date: Wed, 17 Feb 2021 02:20:14 +0000
Message-ID: <113356.rc577279580@nixpkgs.nixlore.dev>
In-Reply-To: <113356.patch.ec37ccb39242@nixpkgs.nixlore.dev>
References: <113356@nixpkgs.nixlore.dev> <113356.patch.ec37ccb39242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113356#discussion_r577279580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pragha/default.nix b/pkgs/applications/audio/pragha/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A lightweight GTK+ music manager - fork of Consonance Music Manager";
> +    homepage = "https://pragha-music-player.github.io/";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ];

please add yourself as a maintainer.
