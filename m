From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sun, 09 Jan 2022 02:48:01 +0000
Message-ID: <153038.c1008217467@nixpkgs.nixlore.dev>
In-Reply-To: <153038@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#issuecomment-1008217467
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and I'd probably split out the nodePackages changes into a separate commit, out of the module changes. If we would need to revert it things would be very messy right now.
