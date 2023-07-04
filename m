From: "austinharris" <austinharris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem5: init at v22.1
Date: Tue, 04 Jul 2023 00:39:55 +0000
Message-ID: <240446.c1619299359@nixpkgs.nixlore.dev>
In-Reply-To: <240446@nixpkgs.nixlore.dev>
References: <240446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240446#issuecomment-1619299359
X-GitHub-Login: austinharris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this after submitting my own PR, but yours is more complete. Couple of comments:

- I needed to set the COLUMNS environment variable to something non-zero to build on my system.
- gem5 builds fine on darwin in general, but this version fails until the next release that has https://github.com/gem5/gem5/commit/c995d969568be1890717093a0722bf3cd77b8207.
- I think pkgs/applications/science/computer-architecture is a more appropriate location than virtualization.
