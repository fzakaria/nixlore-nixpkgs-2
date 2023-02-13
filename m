From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-mobile/qmlkonsole: init at 23.01.0
Date: Mon, 13 Feb 2023 20:34:47 +0000
Message-ID: <216171.rc1104989488@nixpkgs.nixlore.dev>
In-Reply-To: <216171.patch.551245d6c463@nixpkgs.nixlore.dev>
References: <216171@nixpkgs.nixlore.dev> <216171.patch.551245d6c463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216171#discussion_r1104989488
X-GitHub-Login: samueldr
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
> +    license = with licenses; [ gpl2Plus cc0 ];

Considering some source files specifically state GPL 3.0 or later, too, it will have to be added to the list

 - https://invent.kde.org/plasma-mobile/qmlkonsole/-/blob/761abcc5e0aa26dbc4617060859d49a603da882b/src/abouttype.h
 - https://invent.kde.org/plasma-mobile/qmlkonsole/-/blob/761abcc5e0aa26dbc4617060859d49a603da882b/src/abouttype.cpp
