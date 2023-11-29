From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/overseerr: init at 1.32.5
Date: Wed, 29 Nov 2023 23:21:46 +0000
Message-ID: <232915.rc1409982831@nixpkgs.nixlore.dev>
In-Reply-To: <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
References: <232915@nixpkgs.nixlore.dev> <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232915#discussion_r1409982831
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/overseerr/default.nix b/pkgs/servers/overseerr/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    homepage = "https://github.com/sct/overseerr";
> +    longDescription = ''
> +      Overseerr is a free and open source software application for managing requests
> +      for your media library.It integrates with your existing services,
> +      such as Sonarr, Radarr, and Plex!
> +    '';
> +    license = licenses.mit;
> +    maintainers = [ ];

I think it's going to be hard to get it merge without at least one maintainer. It doesn't strictly need to be the PR author, but it is quite common that it is.
