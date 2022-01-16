From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodi.packages.trakt: init at 3.5.0
Date: Sun, 16 Jan 2022 15:47:30 +0000
Message-ID: <155225.rc785459957@nixpkgs.nixlore.dev>
In-Reply-To: <155225.patch.6a7da24a4850@nixpkgs.nixlore.dev>
References: <155225@nixpkgs.nixlore.dev> <155225.patch.6a7da24a4850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155225#discussion_r785459957
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/typing_extensions/default.nix b/pkgs/applications/video/kodi/addons/typing_extensions/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  passthru = {
> +    pythonPath = "lib";
> +  updateScript = addonUpdateScript {
> +    attrPath = "kodi.packages.typing_extensions";
> +  };
> +};

Please keep consistent spacing: 2 spaces per level of indentation.
