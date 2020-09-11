From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing fails to start when using different user
Date: Fri, 11 Sep 2020 16:18:09 +0000
Message-ID: <97389.c691188545@nixpkgs.nixlore.dev>
In-Reply-To: <97389@nixpkgs.nixlore.dev>
References: <97389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97389#issuecomment-691188545
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Why are you interested in running it as yourself?

It should create files in `/home/davidak/info` and sync that folder.

https://codeberg.org/davidak/nixos-config/src/commit/2568db09953b5a0085303eac4cd2d112dad20809/users/davidak/base.nix#L21

Maybe i should have the services data also in my home, like the state of other desktop software? Could that be a recommendation for desktop users?

`dataDir = "/home/davidak/.syncthing";`
