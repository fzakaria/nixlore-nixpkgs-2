From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt5: 5.15.0 -> 5.15.2
Date: Fri, 08 Jan 2021 03:36:40 +0000
Message-ID: <106118.c756526256@nixpkgs.nixlore.dev>
In-Reply-To: <106118@nixpkgs.nixlore.dev>
References: <106118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106118#issuecomment-756526256
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now delivered to the `nixos-20.09` release branch. `vlc`, `smplayer`, `audacious`, `audacity` are all using dark theme now.
But only `psi-plus` for me is still not using dark theme. I checked and discovered that it still linked to Qt 5.14.x. Should it be?
