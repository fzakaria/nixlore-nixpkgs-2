From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] calamares installer: quality of life improvements
Date: Mon, 06 Jun 2022 16:01:16 +0000
Message-ID: <176475.c1147613450@nixpkgs.nixlore.dev>
In-Reply-To: <176475@nixpkgs.nixlore.dev>
References: <176475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176475#issuecomment-1147613450
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The biggest issue I had was https://github.com/calamares/calamares/issues/1106 as this gives a pretty poor experience for laptop users. The installer just says there's no internet and that installation can't proceed, and offers no advice or clues on what to do next. Even worse, once internet is set up, the installer still doesn't proceed and has to be restarted. But I guess that last bit has to wait until 3.3 officially comes out. Still, it would be good to include a message about what to do instead of stopping completely.

It would also be nice to include HiDPI icons. It rendered fine on my system's screen, but all the graphics were clearly pixel-doubled.

I wonder if more informational slides could be added to the installation process. Right now while the user waits for the installation they are just told about the three main "declarative, reliable, reproducible" points. This could be an opportunity to explain to the user the very basics of Nix and NixOS and point them to the manual as well. Even just something like "/etc/nixos/configuration.nix contains your system configuration and declares your installed packages. you'll need to run `nixos-rebuild switch` each time you change it." would be useful.

I'm glad the `nixos-install` log is now viewable in the log pane. Does this also provide a better estimate of install percentage?
