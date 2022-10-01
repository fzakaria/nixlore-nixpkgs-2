From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] RFC: nixos/release: Make aarch64-linux a supported system again
Date: Sat, 01 Oct 2022 18:00:42 +0000
Message-ID: <193600.c1264437604@nixpkgs.nixlore.dev>
In-Reply-To: <193600@nixpkgs.nixlore.dev>
References: <193600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193600#issuecomment-1264437604
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, if we wanted a separate channel in addition to one with both platforms, it would surely be for x86_64, right? (that would open the question of which should be the default, too)

In my opinion, if it was to happen, we'd want the "unqualified" channel to wait for all systems, and as many qualified channel names as we have supported systems. Weird in-betweens with only one arch exposed this way might be confusing for end-users.

Though I don't think there is any need for per-system channels, but I also don't have any data proving it either way.
