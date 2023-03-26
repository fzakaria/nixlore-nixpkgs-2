From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm2pgsql: unpin from fmt_8
Date: Sun, 26 Mar 2023 02:01:01 +0000
Message-ID: <223123.r1357927034@nixpkgs.nixlore.dev>
In-Reply-To: <223123@nixpkgs.nixlore.dev>
References: <223123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223123#pullrequestreview-1357927034
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: Looks good to me. According to the commit messages, openstreetmap/osm2pgsql#1704 (of which openstreetmap/osm2pgsql#1859 referenced in the comment in the here-removed override was a duplicate) was fixed with https://github.com/openstreetmap/osm2pgsql/commit/c8f4af0f04899a0f853ea076658fb2803e7234c1, which got into osm2pgsql 1.8.0 and 1.8.1. NixPkgs is on osm2pgsql 1.8.1 now.

:shipit: Ship it!

Reviewed-by: das-g <das-g@users.noreply.github.com>
