From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix succeedOnFailure
Date: Wed, 16 Nov 2022 09:03:34 +0000
Message-ID: <200917.c1316639194@nixpkgs.nixlore.dev>
In-Reply-To: <200917@nixpkgs.nixlore.dev>
References: <200917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200917#issuecomment-1316639194
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a bad hack for something that should be solved by Nix itself, but alright then. By default the package `tests` attribute doesn't get built on Hydra, so it's probably fine.
