From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Sun, 08 Oct 2023 21:19:24 +0000
Message-ID: <251950.c1752164593@nixpkgs.nixlore.dev>
In-Reply-To: <251950@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#issuecomment-1752164593
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@georgyo Yes:

> One remaining issue is the streaming API. We have to reflect the change in [mastodon/mastodon#24655](https://github.com/mastodon/mastodon/pull/24655), meaning that we have to remove `STREAMING_CLUSTER_NUM` and take care of creating systemd units per streaming instance. Upstream uses systemd unit templating for this, but I think this doesn't make sense on NixOS? The path forward would probably to create systemd units by ourself appropriately.
