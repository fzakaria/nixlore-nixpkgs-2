From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodi.packages.trakt: init at 3.5.0
Date: Sun, 16 Jan 2022 15:56:22 +0000
Message-ID: <155225.rc785461225@nixpkgs.nixlore.dev>
In-Reply-To: <155225.r853691248@nixpkgs.nixlore.dev>
References: <155225@nixpkgs.nixlore.dev> <155225.r853691248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155225#discussion_r785461225
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/trakt-py/default.nix b/pkgs/applications/video/kodi/addons/trakt-py/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    updateScript = addonUpdateScript {
> +      attrPath = "kodi.packages.trakt-py";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Razzeee/script.module.trakt";
> +    description = "Python trakt.py library packed for Kodi.";

```suggestion
    description = "Python trakt.py library packed for Kodi";
```
