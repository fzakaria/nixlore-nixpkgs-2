From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases.nix: convert or remove aliases older than 2019-06-01
Date: Wed, 02 Mar 2022 12:30:44 +0000
Message-ID: <161146.c1056876716@nixpkgs.nixlore.dev>
In-Reply-To: <161146@nixpkgs.nixlore.dev>
References: <161146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161146#issuecomment-1056876716
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any better suggestion than keeping all aliases forever?

I think at the very least aliases should show a warning when used, just like renamed module options. This gives users a chance to update their use, as opposed to randomly breaking. There is no real user facing way to get notified about something becoming an alias.

> Permanent aliases (or non-deprecated) should not be in `aliases.nix` but just among the normal attributes, I think.

The problem with that is that it becomes a blessed name as well (and shows up in search etc.) which is maybe not a good idea always?
