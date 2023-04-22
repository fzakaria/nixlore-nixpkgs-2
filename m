From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell updates examples
Date: Sat, 22 Apr 2023 10:50:50 +0000
Message-ID: <227583.c1518598913@nixpkgs.nixlore.dev>
In-Reply-To: <227583@nixpkgs.nixlore.dev>
References: <227583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227583#issuecomment-1518598913
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool.

We have one subtle distinction, though. `configuration-common.nix` contains overrides which fix the current version of packages. `configuration-nix.nix` contain overrides which are generally needed to build packages and not considered temporary fixes.

So these overrides belong in the other file, sorry.
