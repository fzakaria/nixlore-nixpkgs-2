From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixes xcb error from qt, had to reenable WrapQtApps
Date: Tue, 15 Nov 2022 21:53:39 +0000
Message-ID: <200782.rc1023294646@nixpkgs.nixlore.dev>
In-Reply-To: <200782@nixpkgs.nixlore.dev>
References: <200782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200782#discussion_r1023294646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -80,4 +82,3 @@ python3Packages.buildPythonApplication rec {
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ evanjs ];
>    };
> -}

Revert this
