From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Thu, 06 Jul 2023 22:27:31 +0000
Message-ID: <241690.r1517408369@nixpkgs.nixlore.dev>
In-Reply-To: <241690@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#pullrequestreview-1517408369
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is great! Only thing I might rename is `nix-remote-build` to -> `nix-machines` or something, to reflect the fact that it is only separate because a legacy split of the configuration. (e.g. in a future JSON Nix config world, I would expect those settings to be folded back in and configured the same way as everything else.)

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
