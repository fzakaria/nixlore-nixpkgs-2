From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: add cachix, hci to passthru.tests
Date: Thu, 31 Mar 2022 16:11:17 +0000
Message-ID: <163572.c1084796661@nixpkgs.nixlore.dev>
In-Reply-To: <163572@nixpkgs.nixlore.dev>
References: <163572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163572#issuecomment-1084796661
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the patch. In one example, I've patched the main `nix` to added a propagated build input. In another, I've had to change Nix's narinfo caching behavior, which is not cool to apply to the main `nix`.
I try to avoid the latter anyway, and maybe I've spent enough brain cycles on this to remember this concern. Might go with your solution after all.
