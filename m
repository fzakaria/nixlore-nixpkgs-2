From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Thu, 21 Oct 2021 11:47:18 +0000
Message-ID: <100057.c948531832@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-948531832
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mohe2015 Could you try running `kwriteconfig5 --file startkderc --group General --key systemdBoot true` and relogin? This enables "run with systemd mode" for plasma. Maybe it can fix environment variables.

Yay, that seems to work. So now we need https://github.com/NixOS/nixpkgs/pull/117102 ?
