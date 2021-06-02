From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 26.1.2 -> 27.0.0
Date: Wed, 02 Jun 2021 12:11:22 +0000
Message-ID: <125261.c852974393@nixpkgs.nixlore.dev>
In-Reply-To: <125261@nixpkgs.nixlore.dev>
References: <125261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125261#issuecomment-852974393
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After that the interface is super buggy but you can capture from PipeWire sources. shrug

FWIW, I'm having better luck with wlrobs (with #125308, which has a much more recent version than is currently packaged, plus doesn't require you to manually install it into `~/.config/obs-studio/plugins`). It's not just PipeWire, though— support for Wayland in general is much better now, previously there was just a large rectangular hole in the window where the capture is supposed to be.
