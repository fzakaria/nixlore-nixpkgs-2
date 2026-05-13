From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.acme` security hardening breaks IPv6 resolvers
Date: Wed, 13 May 2026 13:53:14 +0000
Message-ID: <251502.c4441694269@nixpkgs.nixlore.dev>
In-Reply-To: <251502@nixpkgs.nixlore.dev>
References: <251502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251502#issuecomment-4441694269
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they are running on different machines they can't rely on AF_UNIX, because the address family cannot cross the host boundary.
