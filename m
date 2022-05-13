From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libsForQt5.plasmaMobileGear: 21.08 -> 22.04
Date: Fri, 13 May 2022 14:43:06 +0000
Message-ID: <153329.rc872478211@nixpkgs.nixlore.dev>
In-Reply-To: <153329.patch.90a0ce1b3220@nixpkgs.nixlore.dev>
References: <153329@nixpkgs.nixlore.dev> <153329.patch.90a0ce1b3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153329#discussion_r872478211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/plasmatube.nix b/pkgs/applications/plasma-mobile/plasmatube.nix
> @@ -0,0 +1,41 @@
> [...]
> +    gstreamer
> +  ]);
> +
> +  meta = with lib; {
> +    description = "Youtube player powered by an invidious server";
> +    homepage = "https://invent.kde.org/plasma-mobile/plasmatube";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ ];

Thats not great.
