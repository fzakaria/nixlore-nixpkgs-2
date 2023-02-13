From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-mobile/qmlkonsole: init at 23.01.0
Date: Mon, 13 Feb 2023 16:48:22 +0000
Message-ID: <216171.rc1104752627@nixpkgs.nixlore.dev>
In-Reply-To: <216171.patch.551245d6c463@nixpkgs.nixlore.dev>
References: <216171@nixpkgs.nixlore.dev> <216171.patch.551245d6c463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216171#discussion_r1104752627
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/qmlkonsole.nix b/pkgs/applications/plasma-mobile/qmlkonsole.nix
> @@ -0,0 +1,42 @@
> [...]
> +    kwindowsystem
> +    qmltermwidget
> +  ];
> +
> +  meta = with lib; {
> +    description = "Terminal app for Plasma Mobile";
> +    homepage = "https://invent.kde.org/plasma-mobile/qmlkonsole";
> +    license = with licenses; [ gpl2Plus cc-by-40 ];

CC0 is different, no?

Shouldn't this be CC0
