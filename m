From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Wed, 16 Sep 2020 00:06:07 +0000
Message-ID: <98014.c693093287@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#issuecomment-693093287
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be possible to patch chromium to generate consistent extension IDs (perhaps by stripping the /nix/store/<hash>- prefix off the path and depending only on the derivation name.)

Alternately, would it be an option to symlink extensions into the profile and then pass the consistent profile paths? It looks like it would work as symlinks aren't resolved until after the id is generated, but I'm not very familiar with nix policy on what can go in the profile or how to symlink stuff into the profile.
