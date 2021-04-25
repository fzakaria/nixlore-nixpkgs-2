From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mattermost service fails to build in pure evaluation mode (e.g. with flakes)
Date: Sun, 25 Apr 2021 22:10:55 +0000
Message-ID: <111076.c826398021@nixpkgs.nixlore.dev>
In-Reply-To: <111076@nixpkgs.nixlore.dev>
References: <111076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111076#issuecomment-826398021
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add on: config.json is probably necessary because it contains a bunch of preconfigured "reasonable defaults." But it's not necessary to merge them with configured options using Nix.
