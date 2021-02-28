From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Sun, 28 Feb 2021 00:34:19 +0000
Message-ID: <108414.c787210157@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-787210157
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I've thought about this again, and I really don't like using the UUIDs as primary identifiers. These will be the names that people will see (and have to look for) in the search. They are bulky, inconsistent in their casing and comparatively hard to discover. So I somewhat retract my claim about not caring about this.

My proposal for using the informal ID from the extension's URL still stands. But if you prefer, I propose to try remove the number from the name unless there are some collisions.
