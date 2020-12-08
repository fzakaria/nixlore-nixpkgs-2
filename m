From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: Add AF_NETLINK to allowed address families.
Date: Tue, 08 Dec 2020 12:30:19 +0000
Message-ID: <106308.c740591548@nixpkgs.nixlore.dev>
In-Reply-To: <106308@nixpkgs.nixlore.dev>
References: <106308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106308#issuecomment-740591548
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this by myself, and confirmed this PR fixes it. Thanks!

Also verified `nixosTests.unbound` works after this PR, and didn't before. Any idea how we didn't run into this before? :shrug:
