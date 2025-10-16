From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packet Tracer 8 does not launch on sway (nixos-22.05)
Date: Thu, 16 Oct 2025 22:22:56 +0000
Message-ID: <190314.c3413082401@nixpkgs.nixlore.dev>
In-Reply-To: <190314@nixpkgs.nixlore.dev>
References: <190314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190314#issuecomment-3413082401
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check this to make sure it also works on your system:
https://github.com/buckley310/nixpkgs/commit/043eb95fdaea306b4ef2c2bbd10563279b86737a

If that works for you, and you're willing to review a PR, I'll open a PR with it.

I checked out packet tracer 7 while I was in there and it has pretty much the same behavior.
Basically, they don't work if `QT_QPA_PLATFORM=wayland`
