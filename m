From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-unbound-exporter: replace at 0.4.4
Date: Mon, 28 Aug 2023 21:52:40 +0000
Message-ID: <252041.r1599181417@nixpkgs.nixlore.dev>
In-Reply-To: <252041@nixpkgs.nixlore.dev>
References: <252041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252041#pullrequestreview-1599181417
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building compat to map the old options seems pretty easy.

Then again, it's also a pretty simple change for users to just do.

So if nobody has an issue with just having the `mkRemovedOptionModule`s, we can go ahead with this, as is.
