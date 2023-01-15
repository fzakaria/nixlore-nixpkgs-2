From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: 1.36.1 -> 1.37.1
Date: Sun, 15 Jan 2023 10:42:55 +0000
Message-ID: <207270.c1383116754@nixpkgs.nixlore.dev>
In-Reply-To: <207270@nixpkgs.nixlore.dev>
References: <207270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207270#issuecomment-1383116754
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok - I think the fastest way forward for everyone is:

- keep current netdata as netdata-1.36 and show a deprecation warning on evaluation
- make netdata-1.37
- point netdata attribute to 1.36

It's more work for all users, but it's what will get this update out asap
