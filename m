From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixes xcb error from qt, had to reenable WrapQtApps
Date: Wed, 16 Nov 2022 21:56:33 +0000
Message-ID: <200782.rc1024545376@nixpkgs.nixlore.dev>
In-Reply-To: <200782.rc1023294646@nixpkgs.nixlore.dev>
References: <200782@nixpkgs.nixlore.dev> <200782.rc1023294646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200782#discussion_r1024545376
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -80,4 +82,3 @@ python3Packages.buildPythonApplication rec {
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ evanjs ];
>    };
> -}

I will fix, it was a miss on my part, I have it on my system
