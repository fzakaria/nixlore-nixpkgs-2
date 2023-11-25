From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql tests fail in pkgsMusl
Date: Sat, 25 Nov 2023 03:06:53 +0000
Message-ID: <150930.c1826198242@nixpkgs.nixlore.dev>
In-Reply-To: <150930@nixpkgs.nixlore.dev>
References: <150930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150930#issuecomment-1826198242
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patka-123 Thanks for checking this out.

I just tried building `pkgsMusl.postgresql_14`, `pkgsMusl.postgresql_15`, and `pkgsMusl.postgresql_16` on current `nixpkgs-unstable` (commit 8b8c940784459954639), and they all built fine.
