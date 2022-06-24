From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Fri, 24 Jun 2022 14:29:51 +0000
Message-ID: <176661.c1165632835@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1165632835
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's left for this PR to go in? Bootstrapp on aarch64-darwin [seems to have worked](https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1154043806), so someone with x86_64-darwin needs to also test it there?

The change doesn’t affect the x86_64-darwin bootstrap. The SDK is available as a separate option, and I can confirm it builds.

I have a [branch][1] that updates the MoltenVK derivation to build with it on both x86_64-darwin and aarch64-darwin. I’ve been using it to play FFXIV for the last few weeks without any problems. Once this PR is merged, I’ll be opening one to update and bump MoltenVK to 1.1.10.

[1]: https://github.com/reckenrode/nixpkgs/tree/moltenvk-nix-only
