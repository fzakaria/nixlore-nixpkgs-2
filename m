From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprland: init at 0.6.0beta
Date: Mon, 16 May 2022 21:51:25 +0000
Message-ID: <169960.r974593203@nixpkgs.nixlore.dev>
In-Reply-To: <169960@nixpkgs.nixlore.dev>
References: <169960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169960#pullrequestreview-974593203
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I'm not very familiar with the submission process but I was wondering what's stopping this going through into nixpkgs?

Sorry I forgot to respond :o Thanks for looking after this PR. And of course thanks @[wozeparrot](https://github.com/wozeparrot) for your first contribution! Welcome to the Nixpkgs community :)

I gave it a quick look but unfortunately I'm a bit against merging this just yet (personal opinion / can be discussed). The problem is that `wlroots` is still in very active development with lots of breaking changes (until there's a 1.x release). Due to that `wlroots-git` is actually more of a `wlroots-hyprland` (it wouldn't really be re-usable and updating it has a good chance of breaking packages that depend on it). Therefore, I'd wait with this PR until there's a tagged release of `hyprland` or at least until it depends on a tagged version of `wlroots` (or is compatible with one). Another option would be to override `wlroots` (I guess that should be viable/ok - we can go with that approach if you want).

And regarding the dates (e.g., `unstable-23-04-2022`): The technical/ISO format is YYYY-MM-DD (obligatory xkcd: https://xkcd.com/1179/ :D).
