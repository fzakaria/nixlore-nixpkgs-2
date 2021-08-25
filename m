From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Erlang package set improvements
Date: Wed, 25 Aug 2021 17:10:36 +0000
Message-ID: <135450.c905718849@nixpkgs.nixlore.dev>
In-Reply-To: <135450@nixpkgs.nixlore.dev>
References: <135450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135450#issuecomment-905718849
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could be a possible fix: [ee249cb](https://github.com/NixOS/nixpkgs/commit/ee249cbf1f3c9ee0eba083d58c2b3f7c698b0c2e)

Checks out, although you should probably drop the `res.` if possible. Thanks to the `with pkgs;` in `all-packages.nix` this should just work.
