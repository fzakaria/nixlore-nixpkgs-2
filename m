From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rusty-psn, rusty-psn-gui: init at 0.1.2
Date: Fri, 05 Aug 2022 15:52:45 +0000
Message-ID: <185263.rc938950719@nixpkgs.nixlore.dev>
In-Reply-To: <185263.patch.79736fde014e@nixpkgs.nixlore.dev>
References: <185263@nixpkgs.nixlore.dev> <185263.patch.79736fde014e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185263#discussion_r938950719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rusty-psn/default.nix b/pkgs/applications/misc/rusty-psn/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  desktopItems = if gui then [ desktopItem ] else [];
> +
> +  meta = with lib; {
> +    description = "A simple tool to grab updates for PS3 games, directly from Sony's servers using their updates API";
> +    homepage = "";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ AngryAnt ];

```suggestion
    maintainers = with maintainers; [ AngryAnt ];
```
