From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Tue, 01 Jun 2021 18:00:00 +0000
Message-ID: <125156.rc643366898@nixpkgs.nixlore.dev>
In-Reply-To: <125156.rc642923277@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev> <125156.rc642923277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r643366898
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/alligator/default.nix b/pkgs/applications/networking/feedreaders/alligator/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "RSS reader made with kirigami";
> +    homepage = "https://invent.kde.org/plasma-mobile/alligator";
> +    # https://invent.kde.org/plasma-mobile/alligator/-/commit/db30f159c4700244532b17a260deb95551045b7a
> +    #  * SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
> +    license = licenses.gpl3Plus;

You're right.
