From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] space-station-14-launcher: init at 0.20.5
Date: Fri, 24 Mar 2023 21:16:40 +0000
Message-ID: <222941.rc1148062726@nixpkgs.nixlore.dev>
In-Reply-To: <222941.patch.c768d8ff7292@nixpkgs.nixlore.dev>
References: <222941@nixpkgs.nixlore.dev> <222941.patch.c768d8ff7292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222941#discussion_r1148062726
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-station-14-launcher/default.nix b/pkgs/games/space-station-14-launcher/default.nix
> @@ -0,0 +1,143 @@
> [...]
> +      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    '';
> +
> +    meta = with lib; {
> +      description = "Launcher for Space Station 14, a multiplayer game about paranoia and disaster";
> +      homepage = "https://spacestation14.io";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [ zumorica ];

```suggestion
      maintainers = [ maintainers.zumorica ];
```
