From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] installer: split sd cards -> base for bespoke sd images
Date: Sat, 20 Feb 2021 02:03:14 +0000
Message-ID: <110827.c782521705@nixpkgs.nixlore.dev>
In-Reply-To: <110827@nixpkgs.nixlore.dev>
References: <110827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110827#issuecomment-782521705
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It makes sense to provide the -installer versions so users can download them, but for building custom images they don't really offer much since they only override one option.

On the discourse thread, some people raised that this is avery valid use case. I doubt it in a way, omce you ever tried tu build something on the pi (takes days and usually hangs). I think this split will allow for a better re-assessment some poimt in the future.

> One thought I had (not necessarily a suggestion for this PR) is that we might not need sd-image-aarch64-new-kernel.nix and sd-image-raspberrypi4.nix.

Let's leave that for another PR, indeed. But I agree, it might ne wise to deduplicate a little and reduce here.
