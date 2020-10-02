From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Fri, 02 Oct 2020 19:42:38 +0000
Message-ID: <98316.c702923571@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-702923571
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gdm is getting better - it now builds with meson with most of the previously `configureFlags` set in `mesonFlags`. I assume it's not usable yet, and I haven't got to the bottom of the `gnome-session-ctl` and `gnome-settings-daemon` issue, but at least it's a good start.
