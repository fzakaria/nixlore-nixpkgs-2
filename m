From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Fri, 15 Jan 2021 18:12:12 +0000
Message-ID: <108672.c761099781@nixpkgs.nixlore.dev>
In-Reply-To: <108672@nixpkgs.nixlore.dev>
References: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672#issuecomment-761099781
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I just found that a gdm process is *already* running (supposedly outside of systemd?!). Killing it will boot up my GUI. However, the systemd unit stays broken no matter what I do. It will always say the unit's not started and that it can't start it due to the bus name collision. Even after killing everything including dbus itself, the error is the same. Very weird.
