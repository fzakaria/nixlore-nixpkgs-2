From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandoc: set HOMEBREWDIR on macOS
Date: Sat, 03 Apr 2021 12:33:15 +0000
Message-ID: <112441.c812859384@nixpkgs.nixlore.dev>
In-Reply-To: <112441@nixpkgs.nixlore.dev>
References: <112441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112441#issuecomment-812859384
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm postponing this for now. I've been in touch with upstream and they [suggest we could use `HOMEBREWDIR` to allow supporting man pages in `/nix/store` for now](https://inbox.vuxu.org/mandoc-tech/20210330203020.GA94101@athene.usta.de/) which I'd say is more of a priority for us than homebrew support. I think I'll PR this plus a module for mandoc in the next few days.

In the future there may be a way to [exempt multiple directories from the symlink target checks](https://inbox.vuxu.org/mandoc-tech/20210331173434.GA57338@athene.usta.de/) which we then could use to _also_ support homebrew.
