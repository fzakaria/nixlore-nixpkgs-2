From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] installer: split sd cards -> base for bespoke sd images
Date: Sat, 20 Feb 2021 01:45:52 +0000
Message-ID: <110827.r594687014@nixpkgs.nixlore.dev>
In-Reply-To: <110827@nixpkgs.nixlore.dev>
References: <110827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110827#pullrequestreview-594687014
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I haven't tested this, but the possibility of breakage seem limited assuming everything evals.

One thought I had (not necessarily a suggestion for this PR) is that we might not need `sd-image-aarch64-new-kernel.nix` and `sd-image-raspberrypi4.nix`. It makes sense to provide the `-installer` versions so users can download them, but for building custom images they don't really offer much since they only override one option.

Reviewed-by: lopsided98 <lopsided98@users.noreply.github.com>
