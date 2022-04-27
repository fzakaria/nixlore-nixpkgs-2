From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 27 Apr 2022 19:07:12 +0000
Message-ID: <161788.c1111377367@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1111377367
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think having a browser installed by default would be useful to most users.

We can do that for now, but the best solution would be that the desktops install a browser that fits them (GNOME and Pantheon does that, i don't know the other).

Also i think the desktop name heading should be directly above the text, not above the image.

![164957579-26a09b45-0a3e-4272-aa87-0f97a626cb3b](https://user-images.githubusercontent.com/91113/165595747-0f6b3af1-0be8-44c1-a5a8-945015942914.png)

Maybe make it bold and/or 2pt bigger.

Also, i don't like the list style. The "Learn more" should just be a sentence in a new line. Maybe even leave one line empty to separate it from the description text.

The other notices should also just be sentences in a new line. e.g. gnome/plasma "It's a popular choice and well tested on NixOS."

Xfce does not need extra text. has "low resource usage" in text.

The Enlightenment destription misses a "." at the end.

The LXQt description also don't need the extra text "lightwight" because it's in the text.

Suggestion for "No desktop":

>A minimal system without a graphical user interface will be installed. This is great for servers or custom setups with window managers. The configuration can be changed after installation.

I have not tested complex installs with encryption again and will do that as time permits. This get's more and more polished and i'm very happy with our progress.
