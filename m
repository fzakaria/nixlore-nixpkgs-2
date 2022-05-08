From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrmt: init at 1.8, 1.8 -> unstable-04-24
Date: Sun, 08 May 2022 23:28:40 +0000
Message-ID: <163400.rc867555637@nixpkgs.nixlore.dev>
In-Reply-To: <163400.patch.1d7778668a94@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev> <163400.patch.1d7778668a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400#discussion_r867555637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/osrmt/default.nix b/pkgs/applications/science/engineering/osrmt/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Requirements specification and management tool";
> +    homepage = "https://github.com/osrmt/osrmt";
> +    changelog = "https://github.com/osrmt/osrmt/releases";
> +    license = licenses.gpl2;
> +    platforms = with platforms; linux ++ darwin ++ windows;

```suggestion
    platforms = platforms.all;
```
