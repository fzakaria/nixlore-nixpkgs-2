From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: no wallpapers
Date: Mon, 12 Oct 2020 22:23:06 +0000
Message-ID: <100293.c707374888@nixpkgs.nixlore.dev>
In-Reply-To: <100293@nixpkgs.nixlore.dev>
References: <100293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100293#issuecomment-707374888
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, if I revert https://github.com/NixOS/nixpkgs/commit/5100e4f250833d42dffd9c55e3fda82303b606fd it works. This is a regression within the plugin for something that *was* fixed but seems to have broken again. The situation is that, before that commit `/run/current-system/sw/share/backgrounds` is just a single folder with images. After it has a `nixos` folder in it. https://github.com/elementary/switchboard-plug-pantheon-shell/issues/157
