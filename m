From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: gnome-mobile / gnome-shell-mobile / "GNOME Shell Mobile"
Date: Fri, 28 Oct 2022 12:02:06 +0000
Message-ID: <191711.c1294913006@nixpkgs.nixlore.dev>
In-Reply-To: <191711@nixpkgs.nixlore.dev>
References: <191711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191711#issuecomment-1294913006
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to run it on my oneplus-enchilada in this gist: https://gist.github.com/chuangzhu/446399874774b4959923c3af7cd44c87

On my device, I need to set the scale to 300% to activate the mobile UI. However, GDM fails to login in 300% scale after I logout. I have to edit `~/.config/monitors.xml` and change it back to `<scale>2</scale>` from ssh.
