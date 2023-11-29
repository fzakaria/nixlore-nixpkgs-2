From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/overseerr: init at 1.32.5
Date: Wed, 29 Nov 2023 23:20:29 +0000
Message-ID: <232915.rc1409981934@nixpkgs.nixlore.dev>
In-Reply-To: <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
References: <232915@nixpkgs.nixlore.dev> <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232915#discussion_r1409981934
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/overseerr/default.nix b/pkgs/servers/overseerr/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    longDescription = ''
> +      Overseerr is a free and open source software application for managing requests
> +      for your media library.It integrates with your existing services,
> +      such as Sonarr, Radarr, and Plex!
> +    '';
> +    license = licenses.mit;
> +    maintainers = [ ];
> +    platforms = platforms.linux;

Added `changelog` and `mainProgram`

```suggestion
    description = "Request management and media discovery tool for the Plex ecosystem";
    homepage = "https://github.com/sct/overseerr";
    changelog = "https://github.com/sct/overseerr/releases/tag/${src.rev}";
    longDescription = ''
      Overseerr is a free and open source software application for managing requests
      for your media library.It integrates with your existing services,
      such as Sonarr, Radarr, and Plex!
    '';
    license = licenses.mit;
    maintainers = [ ];
    platforms = platforms.linux;
    mainProgram = "overseerr";
```
