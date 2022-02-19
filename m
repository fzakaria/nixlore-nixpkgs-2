From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyradio: add requests and dnspython modules
Date: Sat, 19 Feb 2022 19:15:41 +0000
Message-ID: <151584.c1046086649@nixpkgs.nixlore.dev>
In-Reply-To: <151584@nixpkgs.nixlore.dev>
References: <151584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151584#issuecomment-1046086649
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously I am a noob, but shouldn't the "new" code contain _all_ my approved changes? When I look at https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/audio/pyradio/default.nix (I hope this is the right one), then I am still missing the `sed -i 's/distro = None/distro = NixOS/' pyradio/config`to disable updating and uninstalling pyradio. Also I added myself as maintainer.
