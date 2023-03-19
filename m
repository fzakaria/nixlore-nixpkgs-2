From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] KDE Gear: 22.12 -> 23.04
Date: Sun, 19 Mar 2023 20:39:44 +0000
Message-ID: <221733.rc1141465263@nixpkgs.nixlore.dev>
In-Reply-To: <221733.rc1141465010@nixpkgs.nixlore.dev>
References: <221733@nixpkgs.nixlore.dev> <221733.rc1141465010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221733#discussion_r1141465263
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kpublictransport.nix b/pkgs/applications/kde/kpublictransport.nix
> @@ -10,4 +13,10 @@ mkDerivation {
>      maintainers = [ maintainers.samueldr ];

I reordered the new packages, I'd rather keep existing ones as they are for diffability and clean up in a separate change.
