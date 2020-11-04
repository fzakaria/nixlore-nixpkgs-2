From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] introduce patch(.diff) to slstatus and dmenu
Date: Wed, 04 Nov 2020 10:04:06 +0000
Message-ID: <102559.c721636432@nixpkgs.nixlore.dev>
In-Reply-To: <102559@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559#issuecomment-721636432
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if I offended you, that was not my intend.

I was just asking questions, about how you do things, and if you realized how your changes might affect others, as you overwrite current default behaviour with the patch for `dmenu` beeing basically "deleted".

Also I pointed out that another of your changes does not build at all.

Last but not least, I realise that your work is based on prior art and because of that has to be considered "okay", even though I do not agree with the prior art.

If you want to, you can totally ignore my comment about not liking the way how the changes use the modules, but still, the breaking build of `dmenu-wayland` remains and my question about your intend of dropping the `./xim.patch` for `dmenu`.

I'm totally fine with the intend of making those software easier to configure via modules, though not at the cost of failing builds or unintentionally dropped patches.

So please fix the build for `dmenu-wayland`, or the PR can't be merged, as its not even passing simple evaluation checks. This is the bare minimum to get a proper and meaningful review of someone more experienced with the suckless ecosystem and their integration into nixos/nixpkgs.
