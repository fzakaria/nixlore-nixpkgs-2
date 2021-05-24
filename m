From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 24 May 2021 08:31:03 +0000
Message-ID: <124210.c846877817@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#issuecomment-846877817
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think sterni mentioned we have `fetchNetBSD` for the NetBSD stuff, does it make sense to expose it so it can be used here?

I don't think so, since there are release tarballs.

(I'd actually like fetchNetBSD to go away completely in favour of the
NetBSD release tarballs, but I didn't get to that yet.)
