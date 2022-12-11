From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Sun, 11 Dec 2022 00:03:01 +0000
Message-ID: <205543.c1345412769@nixpkgs.nixlore.dev>
In-Reply-To: <205543@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#issuecomment-1345412769
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>So the CLI does try to open a browser regardless of the --external-browser option? I'm a bit confused here.

Yes, the CLI today (whether or not you build with `xdg-utils`) will try to spawn a browser *if the gateway advertises it is capable of doing so*.

This is why this MR is being authored for openconnect in the first place.

https://gitlab.com/openconnect/openconnect/-/merge_requests/398
