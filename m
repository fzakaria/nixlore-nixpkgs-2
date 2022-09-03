From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `~/.xsession` unless some other session type is explicitly enabled in `configuration.nix`
Date: Sat, 03 Sep 2022 05:51:21 +0000
Message-ID: <177555.c1236055218@nixpkgs.nixlore.dev>
In-Reply-To: <177555@nixpkgs.nixlore.dev>
References: <177555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-1236055218
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a hack or fix?

Just enable some lightwieght session type, such as `services.xserver.desktopManager.xterm.enable = true;`
