From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Sat, 02 Sep 2023 01:02:00 +0000
Message-ID: <251687.r1607807594@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#pullrequestreview-1607807594
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your review and offer to help! guidance much appreciated, especially for the nginx bit.

> Adopting RFC42 could help drastically here, cutting down NGINX complexity and pushing it on the user might be a good idea here too.

I thought RFC42 was pretty much what I did with cryptpad.config being a freeform -- I'll need to look it up again. Or was this about nginx's config?
I left a bigger comment about nginx on the SSL params things so let's continue that discussion here to keep it threaded
