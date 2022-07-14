From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Thu, 14 Jul 2022 01:47:34 +0000
Message-ID: <101229.c1183863859@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-1183863859
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #180931 to update things that were marked broken on x86_64-darwin. I’ll also look over this issue for things I can add to it. There are a handful of things out of scope for that PR (as noted at the top).

Based on feedback from @toonn, I’ve reworked #176661 to bootstrap an 11.0 stdenv for x86_64-darwin. I ran into a blocker yesterday, but I think I got it solved. Unfortunately, it’s going to require a new bootstrap-tools for x86_64-darwin, and I’m not sure how exactly to make that happen.
