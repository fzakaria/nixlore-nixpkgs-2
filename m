From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediathekview: log4j backport needed
Date: Sun, 26 Dec 2021 17:40:54 +0000
Message-ID: <152259.c1001219875@nixpkgs.nixlore.dev>
In-Reply-To: <152259@nixpkgs.nixlore.dev>
References: <152259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152259#issuecomment-1001219875
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See PR https://github.com/NixOS/nixpkgs/pull/152116

Full update depends on updated Java 17 https://github.com/NixOS/nixpkgs/pull/140364, manual patching might be needed in the mean time.

As it is distributed as a binary and log4j is packed into the main jar, I'm a bit stumped at the moment how to approach this.
