From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wayland: fix ScreenCast #106812
Date: Wed, 23 Dec 2020 16:19:00 +0000
Message-ID: <106815.c750370816@nixpkgs.nixlore.dev>
In-Reply-To: <106815@nixpkgs.nixlore.dev>
References: <106815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-750370816
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @calbrecht!
Unfortunately, I am still unable to get this working. I would love to see this working as this is my only current blocker for using a pure Wayland setup :)

What I tried:
* cherry-picked this PR commit on top of the current master (https://github.com/fadenb/nixpkgs/commits/firefox-wayland-screensharing-test) and built a system based on the config provided by @calbrecht 
* (nixpkgs-wayland overlay, session variables, (potentially not needed) systemd user service, ...

Behaviour is the same as before.

Does anyone have a more complete config they are willing to share?
