From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Mon, 12 Dec 2022 12:49:56 +0000
Message-ID: <205399.c1346440920@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1346440920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Querying via the avahi-daemon or any other mechanism should always work without a firewall rule

That is currently not the case and I don't know how to make this work.

> * What is the likely user expectation when avahi gets enabled?

1. That discovering devices on the network works.
2. that publishing a service requires extra configuration, likely touching the firewall.



> FWIW, in Fedora iptables seems to run by default but allows everything. And on Ubuntu, there is no default firewall.

Then we are miles ahead with secure default settings by only allowing openssh and avahi.
