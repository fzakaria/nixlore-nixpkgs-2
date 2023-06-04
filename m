From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sun, 04 Jun 2023 12:14:55 +0000
Message-ID: <225513.c1575546771@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1575546771
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anything keeping this PR back in general?
Maybe requesting a review from any and or all of @NickCao, @fedeinthemix, and @SuperSandro2000 would be appropriate.
(I am using the PR without problems for a long time now, even using it against nixos 23.05 using an override of the form   `julia = (final.callPackage "${inputs.julia-pr}/pkgs/development/compilers/julia" { }).julia_19;`)

It would be convenient to make `augmentedRegistry` an argument of `julia-modules/default.nix`.
