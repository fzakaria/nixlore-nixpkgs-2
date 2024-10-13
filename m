From: "RichardJActon" <RichardJActon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes when I save or open a file
Date: Sun, 13 Oct 2024 10:21:55 +0000
Message-ID: <249616.c2408918914@nixpkgs.nixlore.dev>
In-Reply-To: <249616@nixpkgs.nixlore.dev>
References: <249616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249616#issuecomment-2408918914
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been getting the same error for a while, usually just opening inkscape causes an immediate crash. It is the same in the flatpak on NixOS 24.05 as I get with the nix package. It's been weirdly intermittent sometimes after I update my NixOS flake it works again other times back to crashing. 

It also runs for me with `env -i DISPLAY=$DISPLAY HOME=$HOME XAUTHORITY=$XAUTHORITY inkscape`.

Possibly unrelated but I get a load of: `dconf-WARNING **: 11:30:18.509: failed to commit changes to dconf: Failed to execute child process ?dbus-launch? (No such file or directory` that do not go away with `programs.dconf.enable = true;` set when I run it in the terminal with the above command.
