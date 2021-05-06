From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: EOL kernel, out of date, unstable.
Date: Thu, 06 May 2021 03:16:36 +0000
Message-ID: <121767.c833193635@nixpkgs.nixlore.dev>
In-Reply-To: <121767@nixpkgs.nixlore.dev>
References: <121767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121767#issuecomment-833193635
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i don't think we have the resources to maintain 3 kernels when the one we have is that outdated ;)

the branches for 5.9, and 5.10 are stagnant, once it works it works. We don't have to "maintain" anything, just master.

we just need automation, leavaging: https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix

I already have patches for every signification push Kent made here: https://github.com/YellowOnion/bcachefs-patches
