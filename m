From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Sun, 12 Mar 2023 17:15:48 +0000
Message-ID: <206983.c1465251500@nixpkgs.nixlore.dev>
In-Reply-To: <206983@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#issuecomment-1465251500
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

welp, I thought it was a minor upgrade... But 3.4.0 had a breaking change. We should keep the old version around and use `stateVersion`, but I think we're in a special case, since the current packaged version doesn't really work... (see: https://github.com/netbox-community/netbox/discussions/11139)

I'm not a big fan of defaulting to our 3.3.9 version, and since the issue went unreported for a while, I think it's fine for this instance.

> @minijackson I feel like reintroducing `netbox_3_2` and locking behind a `stateVersion` things is good for NixOS 22.11. We can do it in a follow-up PR, does that work for you?

Isn't 3.3.9 already the version in 22.11? I'd be *very* wary of backwards migrations
