From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toybox: fetchTarball uses toybox's tar implementation and fails
Date: Tue, 06 Apr 2021 10:53:04 +0000
Message-ID: <118651.c814025200@nixpkgs.nixlore.dev>
In-Reply-To: <118651@nixpkgs.nixlore.dev>
References: <118651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118651#issuecomment-814025200
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, the issue is caused when having toybox installed, in the normal `/etc/nixos/configuration.nix` or in home-manager.
