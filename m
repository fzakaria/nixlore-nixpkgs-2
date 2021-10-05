From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsd: patch dependent packages to be compatible with version in nixpkgs
Date: Tue, 05 Oct 2021 23:23:37 +0000
Message-ID: <140523.rc722775920@nixpkgs.nixlore.dev>
In-Reply-To: <140523.rc722222143@nixpkgs.nixlore.dev>
References: <140523@nixpkgs.nixlore.dev> <140523.rc722222143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140523#discussion_r722775920
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/marble.nix b/pkgs/applications/kde/marble.nix
> @@ -18,6 +18,11 @@ mkDerivation {
>      qtscript qtsvg qtquickcontrols qtwebengine shared-mime-info krunner kparts
>      knewstuff gpsd
>    ];
> +  # Remove once upstream supports gpsd 3.23.1

Switched from direct patching to calling fetchpatch on the (now merged) commit from that PR. Thanks!
