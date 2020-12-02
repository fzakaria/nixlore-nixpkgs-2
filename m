From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptools: stable file ordering for sdist
Date: Wed, 02 Dec 2020 19:30:04 +0000
Message-ID: <105680.c737446831@nixpkgs.nixlore.dev>
In-Reply-To: <105680@nixpkgs.nixlore.dev>
References: <105680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105680#issuecomment-737446831
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any downside to sorting archives by name by default? Do people rely on file sorting in archives? That sounds a bit like a hack.

I agree I don't expect people to rely on the ordering. I'm less sure about the mtime, though.
