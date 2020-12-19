From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sat, 19 Dec 2020 23:56:15 +0000
Message-ID: <89775.c748541375@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-748541375
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I tested the build locally against 20.09 nixpkgs and things seem to work. Still waiting on #106830 to be merged for master. And for some reason it looks like a lot of the JDK packages aren't binary cached, and were taking ages to compile on my poor laptop.
