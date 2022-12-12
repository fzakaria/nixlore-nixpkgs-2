From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Mon, 12 Dec 2022 13:11:47 +0000
Message-ID: <205399.c1346469524@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1346469524
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Draft up an RFC for an official written policy on firewall behavior in NixOS so we can avoid the slippery slope mentioned above.

I'd strongly support this, also regardless of the choice in this particular case.

However, I would like to suggest that we do not phrase this in terms of what the firewall does, but in terms of how should a user be made aware that a particular configuration change causes a change in the firewall. For example, IMO if something needs to be explicitly instructed via an option to listen on non-`lo` interfaces, then asking the user to specify a second option that effectively says "please do not countermand by other choice" is superfluous. I would like the problem statement for the RFC to be broad enough to not consider such considerations as out of scope.
