From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build linux-headers on armv6l
Date: Mon, 28 Dec 2020 19:03:27 +0000
Message-ID: <107386.c751830610@nixpkgs.nixlore.dev>
In-Reply-To: <107386@nixpkgs.nixlore.dev>
References: <107386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107386#issuecomment-751830610
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, `nix-build . --arg system '"armv6l-linux"' -A stdenv.__bootPackages.linuxHeaders` also fails when building from scratch on a Pi 0. At this point, I'm pretty sure this patch just breaks building anything natively on aarch32.
