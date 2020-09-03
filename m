From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmw-tes3mp: Move CoreScripts to writeable directory
Date: Thu, 03 Sep 2020 20:34:31 +0000
Message-ID: <97039.c686751109@nixpkgs.nixlore.dev>
In-Reply-To: <97039@nixpkgs.nixlore.dev>
References: <97039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97039#issuecomment-686751109
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rendeko 
That's already resolved
See https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/openmw/tes3mp.nix#L79
After you first run `tes3mp-server` it copies CoreScripts folder from nix store to `~/.config/openmw/CoreScripts` and points to it via
```
$ cat ~/.config/openmw/tes3mp-server.cfg
[Plugins] home = /home/dukzcry/.config/openmw/CoreScripts
```
