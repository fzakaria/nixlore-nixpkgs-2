From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK_THEME is not set by plasma wayland
Date: Sat, 02 Jul 2022 15:24:48 +0000
Message-ID: <155292.c1172915716@nixpkgs.nixlore.dev>
In-Reply-To: <155292@nixpkgs.nixlore.dev>
References: <155292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155292#issuecomment-1172915716
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to delete the entire `.config` and `.local` directories, and even `/etc`, in case there was some rogue configuration file doing something. Still nothing.

EDIT: Sorry, I misinterpreted the issue, setting `GTK_THEME` manually did in fact change the theme (without window decorations etc).
My actual issue is [this](https://github.com/NixOS/nixpkgs/issues/180720).
