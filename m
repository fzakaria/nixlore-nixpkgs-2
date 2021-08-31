From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elasticsearch7: wrap elasticsearch-keystore
Date: Tue, 31 Aug 2021 02:32:48 +0000
Message-ID: <136255.c908847973@nixpkgs.nixlore.dev>
In-Reply-To: <136255@nixpkgs.nixlore.dev>
References: <136255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136255#issuecomment-908847973
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just finished testing this and now with those two fixes, elastic is not complaining anymore.

I'm not sure about using sd inside the elasticsearch preStart, however substituteInPlace wasn't available.

The other thing that I am not sure is about using /var/lib/elasticsearch for logs.

I'm leaving this open for a bit in case anyone is interested.
