From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Thu, 19 Jan 2023 00:14:40 +0000
Message-ID: <195606.c1396268181@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1396268181
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @miangraham!

Unless someone on darwin wants to debug the failing packages, I'm ok with leaving them as is (if allowed), considering they haven't been built in darwin for ages and might need some workarounds from their maintainers.

This doesn't seem to be a Crystal version issue: ameba, oq, thicket, crystal2nix should work on 1.7 and mint is locked to 1.2.
