From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Fri, 20 Oct 2023 15:28:49 +0000
Message-ID: <251950.c1772956827@nixpkgs.nixlore.dev>
In-Reply-To: <251950@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#issuecomment-1772956827
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @Izorkin is right with just doing it like php-fpm does (that means without templating).

That wouldn't be much work also, but I think we'd need to redesign the module options for the streaming server, and that sounds like more work.

I might be more available next week but can't promise anything.
