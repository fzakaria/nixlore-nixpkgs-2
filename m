From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: set nixpkgs.pkgs instead of _module.args.pkgs
Date: Mon, 09 Oct 2023 16:24:38 +0000
Message-ID: <259797.r1664902605@nixpkgs.nixlore.dev>
In-Reply-To: <259797@nixpkgs.nixlore.dev>
References: <259797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259797#pullrequestreview-1664902605
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good, but can you confirm that it doesn't mess with the `withExtraArgs` later down this file? That does some `pkgs` propagation.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
