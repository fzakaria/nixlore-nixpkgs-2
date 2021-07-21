From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Wed, 21 Jul 2021 23:30:48 +0000
Message-ID: <127389.rc674410372@nixpkgs.nixlore.dev>
In-Reply-To: <127389.rc674407513@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev> <127389.rc674407513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#discussion_r674410372
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/default.nix b/pkgs/desktops/plasma-5/default.nix
> @@ -123,12 +123,13 @@ let
>        kscreen = callPackage ./kscreen.nix {};
>        kscreenlocker = callPackage ./kscreenlocker.nix {};
>        ksshaskpass = callPackage ./ksshaskpass.nix {};
> -      ksysguard = callPackage ./ksysguard.nix {};

That would be a reasonable thing to do, yes. It should point people to plasma-systemmonitor.
