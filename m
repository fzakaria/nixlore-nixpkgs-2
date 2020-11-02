From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Mon, 02 Nov 2020 18:59:37 +0000
Message-ID: <102512.c720663264@nixpkgs.nixlore.dev>
In-Reply-To: <102512@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#issuecomment-720663264
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe changing the meta.maintainers attributes will fix OfBorg. 

Please also change this to have three commits, one for the module and one for each package, all of them with commit messages that fit the contribution guidelines. They could look like this:

linuxPackages.decklink: init at 1.16
blackmagicDesktopVideo: init at 1.16
nixos/decklink: init
