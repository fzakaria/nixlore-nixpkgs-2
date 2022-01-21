From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c: remove broken src url
Date: Fri, 21 Jan 2022 01:36:21 +0000
Message-ID: <155915.c1018082447@nixpkgs.nixlore.dev>
In-Reply-To: <155915@nixpkgs.nixlore.dev>
References: <155915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155915#issuecomment-1018082447
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did we even get to those urls? How many different download pages for mariadb things are there, I found at least two…

https://archive.mariadb.org/connector-c-3.2.5/mariadb-connector-c-3.2.5-src.tar.gz and a bunch of mirrors is what I get from one of them, but what you have here also seems to work.

Edit: also, we've missed some patch releases, I opened #155991 for those and cherry-picked this into that.
