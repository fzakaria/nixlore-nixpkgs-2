From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 22 Nov 2022 19:29:42 +0000
Message-ID: <117126.c1324145772@nixpkgs.nixlore.dev>
In-Reply-To: <117126@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#issuecomment-1324145772
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Than I oftentimes had trouble getting to the gist of what you are actually doing here or what problem you are fixing.

I have a PostgreSQL database running on a physical server and mastodon running in a virtual machine. The current version of the mastodon service does not allow to work with the remote database.

> Nevertheless I'm willing to give it another try. I'd be even okay if this goes forward without the test I wanted from you. We can add it at a later time, when the code duplication problems have been solved.

In case you haven't noticed, I've already added a test with remote database support.
