From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mellowplayer: init at 3.6.4
Date: Wed, 08 Jul 2020 17:42:30 +0000
Message-ID: <92653.rc451718505@nixpkgs.nixlore.dev>
In-Reply-To: <92653.rc451661012@nixpkgs.nixlore.dev>
References: <92653@nixpkgs.nixlore.dev> <92653.rc451661012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92653#discussion_r451718505
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mellowplayer/default.nix b/pkgs/applications/audio/mellowplayer/default.nix
> @@ -0,0 +1,65 @@
> +{ cmake
> +, fetchFromGitLab
> +, lib
> +, libnotify
> +, pkgconfig
> +, qt5

I had it like this in the first version but decided to change it :facepalm: The reason I changed it is because I needed `mkDerivation` from `qt5`. I'll revert back to my first version then.
