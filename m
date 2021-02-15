From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: update service configuration
Date: Mon, 15 Feb 2021 08:49:30 +0000
Message-ID: <113031.c779063234@nixpkgs.nixlore.dev>
In-Reply-To: <113031@nixpkgs.nixlore.dev>
References: <113031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113031#issuecomment-779063234
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble reviewing all the changes at once. I guess merging the first 5 commits would be fine for me, but could you open a separate PR for `nixos/mastodon: enable sandbox mode`? I'd like to have a separate look on it, without letting the other commits waiting.

Also could you reword `enable sandbox mode` to something like `harden module`, as it is not a mode that can be disabled/enabled?

In general I'd prefer PRs opened on a feature-by-feature basis, not as a collection of useful changes.
