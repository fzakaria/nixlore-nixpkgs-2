From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Sun, 13 Mar 2022 05:08:00 +0000
Message-ID: <120015.c1066027673@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#issuecomment-1066027673
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About making cpio archives, Linux provides a utility to do so without copying files around, and I have something made here in a WIP project to "borrow" the utility from Linux:

 - https://github.com/celun/celun/blob/41bd4c1f870ce73d59bb1348de6cabac7a145da3/pkgs/mkCpio/default.nix

And a module that produces the file format used by that utility:

 - https://github.com/celun/celun/blob/41bd4c1f870ce73d59bb1348de6cabac7a145da3/modules/wip/stage-1/contents.nix

I have no idea if it's any better than what you're using in your rework, @bobvanderlinden, but that's another option to look at I guess.
