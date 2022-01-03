From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeef/plugins: add the gnome-mmkeys plugin
Date: Mon, 03 Jan 2022 16:54:59 +0000
Message-ID: <153352.c1004222587@nixpkgs.nixlore.dev>
In-Reply-To: <153352@nixpkgs.nixlore.dev>
References: <153352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153352#issuecomment-1004222587
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will stop working in next GNOME release: https://www.hadess.net/2021/10/psa-gnome-settings-daemons-mediakeys.html

The recommended replacement is MPRIS, which is implemented by `deadbeefPlugins.mpris2` plug-in.
