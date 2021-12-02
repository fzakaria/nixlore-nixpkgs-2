From: "tomprince" <tomprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] Fix some places where python2 packages fail to evaluate.
Date: Thu, 02 Dec 2021 21:52:48 +0000
Message-ID: <148329.c985030557@nixpkgs.nixlore.dev>
In-Reply-To: <148329@nixpkgs.nixlore.dev>
References: <148329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148329#issuecomment-985030557
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> disabling for Python 2 should be done in `python2-packages.nix`

Hmm. I was matching some existing examples in the `python-packages.nix` file. In any case, I've switched to doing in `python2-packages.nix`, and as a separate commit, changed the existing examples as well (both here and in #148328).
