From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland compositor / wayland window manager
Date: Sat, 16 Apr 2022 17:36:01 +0000
Message-ID: <168392.c1100715744@nixpkgs.nixlore.dev>
In-Reply-To: <168392@nixpkgs.nixlore.dev>
References: <168392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168392#issuecomment-1100715744
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`master` only has wlroots `0.15.1` which does not work with Hyprland as it requires wlroots git. So you would also have to package wlroots git.
