From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE, unable to read dark/light color scheme preference
Date: Fri, 10 Feb 2023 02:10:00 +0000
Message-ID: <202810.c1425079832@nixpkgs.nixlore.dev>
In-Reply-To: <202810@nixpkgs.nixlore.dev>
References: <202810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202810#issuecomment-1425079832
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xdg-desktop-portal' is the culprit.

I’m guessing it’s a race condition of some kind because restarting it with `systemctl --user restart xdg-desktop-portal' makes it work as expected.
