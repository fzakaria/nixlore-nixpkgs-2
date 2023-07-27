From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Thu, 27 Jul 2023 15:19:36 +0000
Message-ID: <241717.c1653836675@nixpkgs.nixlore.dev>
In-Reply-To: <241717@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#issuecomment-1653836675
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cleaned stuff up a tiny bit by playing around with the tests and commented some stuff. The huge amount of disabled tests likely needs to stay - I've checked them all in a less-pure `nix-shell` from my graphical session and all the ones with the OpenGL context error and signal spy misses seem to work there.

I think this is more or less ready. I will "backport" the changes I've made since the first commit to my big Lomiri branch to test that it doesn't break stuff *too* much (the localisation one might need some changes, but it'll work abit better than before), then squash away all the commits and mark it ready.
