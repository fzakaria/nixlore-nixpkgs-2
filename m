From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: 3.2.1 -> 3.3.1
Date: Thu, 10 Dec 2020 16:37:41 +0000
Message-ID: <106549.c742636972@nixpkgs.nixlore.dev>
In-Reply-To: <106549@nixpkgs.nixlore.dev>
References: <106549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106549#issuecomment-742636972
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak good idea but for Nixpkgs it is fine since Python 3.5 was already removed in 49f4475307505514e7cc28b03b41ab928f508cb7 (and for Python 2 the cryptography version was locked to 2.9.2). But I could add it if there are any overlays, etc. that still use Python 3.5 and aren't based on a stable NixOS channel or if we prefer to always add `disabled` if the information is available.
