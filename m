From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscord-installer: 1.0.0-beta -> 1.1.1
Date: Tue, 24 May 2022 22:34:56 +0000
Message-ID: <153681.rc881023633@nixpkgs.nixlore.dev>
In-Reply-To: <153681.patch.1bb6c04ea225@nixpkgs.nixlore.dev>
References: <153681@nixpkgs.nixlore.dev> <153681.patch.1bb6c04ea225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153681#discussion_r881023633
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscord-installer/default.nix b/pkgs/tools/misc/betterdiscord-installer/default.nix
> @@ -26,7 +26,7 @@ in appimageTools.wrapType2 {
>      description = "Installer for BetterDiscord";
>      homepage = "https://betterdiscord.app";
>      license = licenses.mit;
> -    maintainers = [ maintainers.ivar ];
> +    maintainers = [ maintainers.ivar maintainers["3nt3"] ];

This has the wrong syntax, it should just be `maintainers.3nt3`
