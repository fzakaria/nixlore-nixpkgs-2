From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Fri, 22 Apr 2022 16:07:34 +0000
Message-ID: <161788.c1106658298@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1106658298
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Desktop and unfree should be moved between Users and partitions on the left. Similar to this https://user-images.githubusercontent.com/2560255/136867695-ffd748b8-12c2-4005-92a8-c7b1cbc9e74c.png

Can you rename the "Unfree" item on the left to "Unfree Software"? It should also be like that in the summary. Also "Unfree software allowed" instead just "unfree" in summary.

The desktops need a description. You can use public reception like GNOME und Plasma are "popular choices" und Xfce "works well on old hardware", but also the official description from their website. Also add a link at the end: "Learn more on https://www.xfce.org/" (should be clickable) That should help the user to make a decision.

here are descriptions of desktops that might help: https://wiki.rebornos.org/customization/desktops

I think now we can remove the Lumina Desktop. All other got positive feedback. (Enlightenment Desktop also made a bad impression on me, but maybe it's just the style that looks broken)

We should use the last page for some onboarding. "You can change every setting later except the bootloader. Check the manual for instructions on how to install software, upgrade the system or enable services. You find ways to get in touch with the community on the website!"
