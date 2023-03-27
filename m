From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Mon, 27 Mar 2023 15:03:08 +0000
Message-ID: <216737.c1485283710@nixpkgs.nixlore.dev>
In-Reply-To: <216737@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#issuecomment-1485283710
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I commonly rebase to nixos-unstable (not master unless merge conflicts, since if you are not lucky you sometimes need to build webkitgtk) `git fetch origin nixos-unstable:nixos-unstable && git rebase nixos-unstable` (all my branches are unshallowed, this is actually more convenient to me after the first full clone tbh).

I will actually also recommend testing this against the GNOME 44 PR (though if you rebase against this you cannot push the rebased commits here since things will mess up), the most recent finished eval is 7c49b47b5dfbc89252fa7c0618c5178939ec613f, mainly for mutter 44 (I think budgie should already support that) and glib 2.76 (for the slice allocator removal).
