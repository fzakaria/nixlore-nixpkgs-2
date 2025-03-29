From: "codethief" <codethief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.xsession` takes priority over selected X session in display manager
Date: Sat, 29 Mar 2025 00:18:02 +0000
Message-ID: <190442.c2762920682@nixpkgs.nixlore.dev>
In-Reply-To: <190442@nixpkgs.nixlore.dev>
References: <190442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190442#issuecomment-2762920682
X-GitHub-Login: codethief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a Nix beginner admittedly but coming from 15 years on Ubuntu and another couple years on ArchLinux this behavior has really thrown me off. 

Due to https://github.com/NixOS/nixpkgs/issues/177555 I cannot easily use my own hand-crafted `~/.xsession` but due to the behavior described by OP in the present ticket I cannot just use `services.displayManager.defaultSession = "none+i3"`, either, at least not while I still have my `~/.xsession` lying around. In other words: I also can't easily configure different sessions for my display manager, where one session executes `~/.xsession` and the other one does something else entirely.
