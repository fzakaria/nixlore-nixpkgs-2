From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.x: fix cross compilation to windows
Date: Sat, 31 Jul 2021 10:53:43 +0000
Message-ID: <132199.c890329667@nixpkgs.nixlore.dev>
In-Reply-To: <132199@nixpkgs.nixlore.dev>
References: <132199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132199#issuecomment-890329667
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sounds like a good idea. If it’s pain, imo we don‘t need it for 8.6 and 8.8, but we definitely wont to keep the change for the future.

The overlay sounds like a smart solution. However there are plans to refactor the ghc derivation anyways, to have more code reuse between multiple ghc version (and also we need to update it to the new ghc build system, hadrian, at some point in the future.) But I am not sure what exactly that means for your change.

Anyways I’ll leave this one to @sternenseemann because he’s our cross-compiling guy.
