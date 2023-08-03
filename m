From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Thu, 03 Aug 2023 17:46:03 +0000
Message-ID: <241992.c1664386964@nixpkgs.nixlore.dev>
In-Reply-To: <241992@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1664386964
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've tried copying your expression and added (pkgs.callPackage ../custompkgs/beeper {inherit pkgs;}) to environment.systemPackages, but got
> 
> Do you have somewhere I can take a look at your nix configuration?

somewhat embarassing, I found the problem, which is just that I forgot saving the file. Sorry about that 😄 It works as expected on gnome/wayland 👍🏻
