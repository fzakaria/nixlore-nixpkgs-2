From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rhythmbox Python plugins don't work
Date: Fri, 01 Oct 2021 00:18:59 +0000
Message-ID: <140078.c931796336@nixpkgs.nixlore.dev>
In-Reply-To: <140078@nixpkgs.nixlore.dev>
References: <140078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140078#issuecomment-931796336
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried moving `python3Packages.pygobject3` to propagatedBuildInputs, but it still doesn't seem to work. And buildInputs already includes `python3` in the nixpkgs derivation, right? https://github.com/NixOS/nixpkgs/blob/9a23237031b385945132c8dac7d7ad97ece67408/pkgs/applications/audio/rhythmbox/default.nix#L57-L58
