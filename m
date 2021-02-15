From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: update service configuration
Date: Mon, 15 Feb 2021 14:52:54 +0000
Message-ID: <113031.c779271755@nixpkgs.nixlore.dev>
In-Reply-To: <113031@nixpkgs.nixlore.dev>
References: <113031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113031#issuecomment-779271755
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen error working `mastodon-init-db-start` with remote database:
```
mastodon-init-db-start[68548]: psql: could not connect to server: No such file or directory
mastodon-init-db-start[68548]:         Is the server running locally and accepting
mastodon-init-db-start[68548]:         connections on Unix domain socket "/run/postgresql/.s.PGSQL.5432"?
mastodon-init-db-start[68546]: /nix/store/7rjxm6cmrkd9rifxpdaf8kbfrmb43vx8-unit-script-mastodon-init-db-start/bin/mastodon-init-db-start: line 6: [: -eq: unary operator expected
mastodon-init-db-start[68550]: Your database collation is susceptible to index corruption.
mastodon-init-db-start[68550]:   (This warning does not indicate that index corruption has occured and can be ignored)
mastodon-init-db-start[68550]:   (To learn more, visit: https://docs.joinmastodon.org/admin/troubleshooting/index-corruption/)

```
I can't fix the error.
