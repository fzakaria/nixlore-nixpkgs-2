From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: embeddedd browser not working with latest update
Date: Sat, 11 Sep 2021 20:45:17 +0000
Message-ID: <137279.c917477413@nixpkgs.nixlore.dev>
In-Reply-To: <137279@nixpkgs.nixlore.dev>
References: <137279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137279#issuecomment-917477413
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't fix it for me with or without the Steam client beta. I'm on unstable/gnome/wayland.

This fixes it for me; are you using `programs.steam.enable` ? You'll have to override the package with `nixpkgs.config.packageOverrides` I think.
