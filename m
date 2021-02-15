From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: enable sandbox mode
Date: Mon, 15 Feb 2021 17:14:40 +0000
Message-ID: <113100.r590635693@nixpkgs.nixlore.dev>
In-Reply-To: <113100@nixpkgs.nixlore.dev>
References: <113100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113100#pullrequestreview-590635693
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Minimal testing.

I think we should *especially* test this with a few extensions (eg. `postgis`) and involve a few more folks using PostgreSQL before merging this, because reverting this on a per-config basis will be a bit more involved with all the options set.
