From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver` naming is confusing
Date: Mon, 10 Aug 2020 17:04:02 +0000
Message-ID: <94799.c671474594@nixpkgs.nixlore.dev>
In-Reply-To: <94799@nixpkgs.nixlore.dev>
References: <94799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94799#issuecomment-671474594
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure if there's a suggestion to a solution here? `services.xserver.enable` is a perfectly correct naming for enabling xserver, and 99% of the desktop-managers still need xserver, excluding gnome which has a wayland and a xorg session.

(Note, we still don't even have plasma5 with its wayland session yet :frowning: )

Is it that you believed gnome to be a wayland only environment, and were confused that you had to enable xserver?
I can understand that assumption even if it didn't turn out to be true.

So I don't think we can do away with `services.xserver.*`,  but I think there should be another namespace to cater to wayland only environments.
