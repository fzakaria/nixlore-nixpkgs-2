From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update settings after Gnome 40 update
Date: Sun, 16 May 2021 21:49:46 +0000
Message-ID: <123265.c841882302@nixpkgs.nixlore.dev>
In-Reply-To: <123265@nixpkgs.nixlore.dev>
References: <123265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123265#issuecomment-841882302
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like dconf switched to d-bus activation so we need to add it to `systemd.packages`. But weirdly the activation works for me and the service is found, even though I do not have it in.

https://gitlab.gnome.org/GNOME/dconf/-/commit/2781a8684855e4120c9948d8b40880bafafe1b12
