From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: enable hardening mode
Date: Wed, 24 Mar 2021 14:13:40 +0000
Message-ID: <113190.r619769289@nixpkgs.nixlore.dev>
In-Reply-To: <113190@nixpkgs.nixlore.dev>
References: <113190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113190#pullrequestreview-619769289
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not writing back for so long. I have to admit I somewhat postponed reviewing this PR, as I don't know much about Systemd's hardening options and I was afraid I'd overlook something that could break the service. Still, I think it's great to have the Mastodon service run in a more restricted environment.

I just realised that you upstreamed these changes! Given that these changes were accepted (and you already tested them), I'd say lets just roll with upstreams recommendations without further testing :sunglasses:
