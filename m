From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elk6: remove
Date: Wed, 15 Mar 2023 20:16:48 +0000
Message-ID: <194420.c1470781247@nixpkgs.nixlore.dev>
In-Reply-To: <194420@nixpkgs.nixlore.dev>
References: <194420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194420#issuecomment-1470781247
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dpausp Both ES6 and ES7 will not be part of 23.05, so please look into how you can keep graylog working, if you still rely on that.
> 
> We will not delay this backport for another release, when the issue was well known.

@mweinelt ACK, we decided to drop graylog in favor of Loki for the Flying Circus platform and I don't have the time to keep graylog working myself.
