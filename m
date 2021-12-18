From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: add support for plugins
Date: Sat, 18 Dec 2021 18:38:08 +0000
Message-ID: <151155.r835794049@nixpkgs.nixlore.dev>
In-Reply-To: <151155@nixpkgs.nixlore.dev>
References: <151155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151155#pullrequestreview-835794049
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it would be better to just let `librime` accepts a list of plugin for it to build together with, which should make things simpler

> which will cause mass rebuilding for referrers if new plugins are added

Only `fcitx5-rime`/`ibus-rime` and `brise` depends on it so it is probably acceptable?

However, nowadays I use chewing and basically don't use rime anymore, so it would be better to find some rime user to do the review.

Also please feel free to remove me and add you folks as maintainer if you would like. Thanks!
