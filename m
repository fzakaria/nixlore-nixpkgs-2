From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysimplegui: mark broken on darwin
Date: Thu, 11 May 2023 13:28:00 +0000
Message-ID: <231194.c1544012195@nixpkgs.nixlore.dev>
In-Reply-To: <231194@nixpkgs.nixlore.dev>
References: <231194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231194#issuecomment-1544012195
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pythonPackages` is an alias for `python2.pkgs`, which probably isn't what you meant. You'll want `python310Packages` instead for now.

It treats the combinatory explosion.

If you reference `python310Packages.pysimplegui` it works fine
