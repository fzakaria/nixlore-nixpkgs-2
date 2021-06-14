From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Mon, 14 Jun 2021 12:26:47 +0000
Message-ID: <106862.c860643608@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-860643608
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sbourdeauducq Most likely yes, with 

> for all name server modules in nixpkgs

I meant that we'd write a `mkIf` for all of them, or introduce an option that defines what nameserver modules to wait on, that each of the nameservers set.
