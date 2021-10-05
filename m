From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: remove NIX_AUTO_INSTALL
Date: Tue, 05 Oct 2021 09:15:26 +0000
Message-ID: <140519.c934222657@nixpkgs.nixlore.dev>
In-Reply-To: <140519@nixpkgs.nixlore.dev>
References: <140519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140519#issuecomment-934222657
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think at this point it's pretty much consensus within the community that nix-env is a footgun, especially for beginners.

I disagree with this "consensus". The ability to install and upgrade packages independently is the whole reason Nix exists in the first place. Declarative package management is nice for advanced users but not appropriate in many cases.

However, `NIX_AUTO_INSTALL` was always a bit of a joke so I'm fine with removing it.
