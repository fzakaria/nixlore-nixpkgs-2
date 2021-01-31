From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailspring: GLib-GIO-ERROR: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Sun, 31 Jan 2021 06:18:43 +0000
Message-ID: <111368.c770334151@nixpkgs.nixlore.dev>
In-Reply-To: <111368@nixpkgs.nixlore.dev>
References: <111368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111368#issuecomment-770334151
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is missing `wrapGAppsHook` in `nativeBuildInputs`. See the gnome section of the nixpkgs manual
