From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: update service configuration
Date: Mon, 15 Feb 2021 15:22:31 +0000
Message-ID: <113031.c779290284@nixpkgs.nixlore.dev>
In-Reply-To: <113031@nixpkgs.nixlore.dev>
References: <113031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113031#issuecomment-779290284
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin I suppose this wasn't introduced by this PR but existed before?

Could you try setting `PGDATABASE`, `PGHOST`, `PGPORT`, `PGUSER` as env vars for `mastodon-init-db.service`? I have no setup with a remote database to test on.

We should test this in the NixOS integration tests I'm currently working on.
