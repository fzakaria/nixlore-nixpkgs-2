From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Barrier is unmaintained - alternative is available
Date: Mon, 10 Jun 2024 20:00:18 +0000
Message-ID: <194432.c2159182658@nixpkgs.nixlore.dev>
In-Reply-To: <194432@nixpkgs.nixlore.dev>
References: <194432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194432#issuecomment-2159182658
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I understand that, but the main issue is that Input Leap hasn't had a stable release yet - I would've rather that the derivation was kept in the unstable channel, and out of the main release channels for now.
> 
> Building from Git certainly isn't recommended at this stage.

It would stay in the unstable channel till the next release (which is in November) unless someone makes a backport PR. Also, building stuff from source is no strange matter in Nixpkgs — it's actually the preferred way, if possible.
