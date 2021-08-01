From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable/unstable-small boot tests blocked due to alsa-firmware failing `nix verify`
Date: Sun, 01 Aug 2021 08:59:32 +0000
Message-ID: <132286.c890479776@nixpkgs.nixlore.dev>
In-Reply-To: <132286@nixpkgs.nixlore.dev>
References: <132286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132286#issuecomment-890479776
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm understanding correctly, this is a simple non-reproducable build, and due to some messy nix behavior, that is manifesting as a failed `verify`, since the narinfos come from two places with two different ideas of what the final output hash should be?

I don't believe enforcing true reproducibility as a channel blocker is the intention of this test, right?
