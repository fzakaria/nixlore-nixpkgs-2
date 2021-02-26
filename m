From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Fri, 26 Feb 2021 14:11:48 +0000
Message-ID: <108414.c786670723@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-786670723
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An alternative proposal would be to only package the buildGnomeExtension and the JSON index together with some convenience tooling, so that everybody effectively assembles the parts themselves. I'm slightly against this, but at least it would solve the "communicate that things may break" issue.

Yeah, I'm against this as well. As mentioned there is just too few extensions for it to be worth doing that.

> Speaking of which, as long as there is little to no manual overhead to the individual extensions, I'd be willing to maintain them all.

Considering you mentioned someway of creating automated testing, I think we're all in good hands :grin: 

---

Overall the proposed changes are fine. But I would still harp on the index-id -> uuid change, because out of context it just feels weird to have some numbers with no apparent reason (to the enduser) in the package name. UUID's are typically suited for this purpose and somewhat ubiquitous with certain people.
