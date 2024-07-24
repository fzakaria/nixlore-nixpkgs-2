From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Wed, 24 Jul 2024 04:09:11 +0000
Message-ID: <169143.c2246825541@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-2246825541
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar @fufexan I am noticing this on GDM + Hyprland as well, due to `graphical-session.target` not being started at all in Wayland sessions in GDM, [many services](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20graphical-session.target&type=code) that depend on it do not get started at all, including [polkit-gnome](https://github.com/rxyhn/yuki/blob/2fcbd0c1cde5fcd6e2236b0aa90c72629dbb3740/modules/system/services/gnome/polkit-gnome.nix#L5).
