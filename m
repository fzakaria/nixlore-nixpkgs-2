From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Powercord
Date: Tue, 31 Aug 2021 07:31:16 +0000
Message-ID: <133206.c908975890@nixpkgs.nixlore.dev>
In-Reply-To: <133206@nixpkgs.nixlore.dev>
References: <133206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133206#issuecomment-908975890
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@huantianad there's a flake for Powercord already, https://github.com/LavaDesu/powercord-overlay. Even if you don't use flakes, you can still use that overlay.

Packaging something like Powercord isn't possible in Nixpkgs the way BetterDiscord is packaged, since it needs to modify the core components of Discord, which are in the store. In order to get it to install, we need to apply Powercord when building Discord itself, so they're coupled in the same store path.
