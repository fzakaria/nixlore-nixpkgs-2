From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of packaging the Deepin Desktop Environment (DDE)
Date: Fri, 07 Aug 2020 18:36:15 +0000
Message-ID: <94870.c670653605@nixpkgs.nixlore.dev>
In-Reply-To: <94870@nixpkgs.nixlore.dev>
References: <94870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94870#issuecomment-670653605
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was also on my mind as well, it seems that having the desktop environment won't be feasible for us atm without a contact point inside Deepin. I believe other distro's that were packaging Deepin have had to make similar calls. One notably was OpenSUSE, which was instigated by  some serious security issues in regards to dbus. And things like that could only be handled better with a security contact. IMHO, this project would be okay to abandon and remove the desktop packages from nixpkgs. However, I believe some of the applications could remain in nixpkgs, or is there an issue with even those?

You are in no way inclined to maintain those if you do not wish too, but I'd think at the bear minimum those shouldn't be too difficult to keep in nixpkgs. Let me know what your thoughts are, and re your ping on IRC (which I assume might be in relation to this), if you need to discuss further we should do so in a PM either on Freenode or if you're available on Matrix.

---

If we do decide to remove all or a large portion of DDE we should try to do it in a clearly defined way. Making sure we have release notes and the not cosmetically elegant `throw` in `aliases.nix` that gets the point across.
