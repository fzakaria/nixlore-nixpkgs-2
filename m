From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: fix reboots after 56d7e7492cbf2d61bd570f5b0a8015040e80aae9
Date: Sat, 09 Jan 2021 21:36:48 +0000
Message-ID: <108881.c757370775@nixpkgs.nixlore.dev>
In-Reply-To: <108881@nixpkgs.nixlore.dev>
References: <108881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108881#issuecomment-757370775
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Ah I misunderstood how nix processes these (my issue isn't with the upstream unit but by defining tmp.mount _twice_).

We should avoid having needless override confs tho bc they're somewhat non-obvious when debugging a system for most people I think.
