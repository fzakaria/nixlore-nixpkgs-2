From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nautilus: 3.34.2 -> 3.34.3
Date: Mon, 13 Jul 2020 14:04:23 +0000
Message-ID: <93056.c657580936@nixpkgs.nixlore.dev>
In-Reply-To: <93056@nixpkgs.nixlore.dev>
References: <93056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93056#issuecomment-657580936
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually group them in unstable too, since there are many packages released at approximately the same time.

https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+sort%3Aupdated-desc+gnome+updates+staging+is%3Amerged+

For new major releases, we typically do a single mega-update since packages often depend on each other.

For point releases, where there are usually only non-breaking changes, we settled up on making two pull requests, one for master and one for staging to maximize update speed and minimize the effort. (https://github.com/NixOS/nixpkgs/issues/57609 can help a lot)

When we are busy @r-ryantm, makes an update before we do and it only [currently](https://github.com/ryantm/nixpkgs-update/issues/29) supports one pull request per update. This works for point releases, but when a new major release is approaching, we need to [blacklist](https://github.com/ryantm/nixpkgs-update/commit/639f5007cf43e2fed277cd79fa1d5a34b812611a) GNOME updates in the bot.
