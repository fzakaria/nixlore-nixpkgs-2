From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: freeform options
Date: Wed, 30 Aug 2023 04:50:26 +0000
Message-ID: <250538.r1601827793@nixpkgs.nixlore.dev>
In-Reply-To: <250538@nixpkgs.nixlore.dev>
References: <250538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250538#pullrequestreview-1601827793
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am (perhaps unsurprisingly) largely in favor of these changes.

As I mentioned elsewhere, I would like to reintroduce at least a _few_ of the typed options alongside the freeform opts, mostly the very simple hardening options, such as not listening on all interfaces etc.

I do agree that we can add on more of these _later_, but the behaviour of going from listening on loopback to listening on everything can in many cases be silent in test cases, so I think we should at least deal with that.

Also great work so far. I would like to set up a test cluster for this as well, if time permits, but it won't be this week, and it shouldn't bar this from approval if someone else feels confident :)
