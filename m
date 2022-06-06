From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterlockscreen: wrap with dbus and dunst
Date: Mon, 06 Jun 2022 19:00:58 +0000
Message-ID: <176335.c1147785875@nixpkgs.nixlore.dev>
In-Reply-To: <176335@nixpkgs.nixlore.dev>
References: <176335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176335#issuecomment-1147785875
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the heads-up as I have installed / configured dunst system-wide it seems to work without it

Yeah, my guess is that this may be something to do with the system-wide `$PATH` - I don't have `dunst` present on the `environment.systemPackages` level so maybe defining it explicitly here lets the script find `dunstctl` properly.
