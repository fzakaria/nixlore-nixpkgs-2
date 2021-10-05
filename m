From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsd: patch dependent packages to be compatible with version in nixpkgs
Date: Tue, 05 Oct 2021 13:07:28 +0000
Message-ID: <140523.rc722222143@nixpkgs.nixlore.dev>
In-Reply-To: <140523.patch.e08f54959964@nixpkgs.nixlore.dev>
References: <140523@nixpkgs.nixlore.dev> <140523.patch.e08f54959964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140523#discussion_r722222143
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/marble.nix b/pkgs/applications/kde/marble.nix
> @@ -18,6 +18,11 @@ mkDerivation {
>      qtscript qtsvg qtquickcontrols qtwebengine shared-mime-info krunner kparts
>      knewstuff gpsd
>    ];
> +  # Remove once upstream supports gpsd 3.23.1

Please add a link to the upstream MR @CrystalGamma mentioned in #139794 (https://invent.kde.org/education/marble/-/merge_requests/57). I would prefer to use the patch from that MR directly, but if you prefer `substituteInPlace` that is also okay.
