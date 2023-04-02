From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Sun, 02 Apr 2023 23:23:13 +0000
Message-ID: <223861.c1493465697@nixpkgs.nixlore.dev>
In-Reply-To: <223861@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#issuecomment-1493465697
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM if we can wait until `staging` branch-off on 2023-May-15.
> 

Thank you for the review!

As I understand it, cache.nixos.org won't have packages with this PR applied in at least 40 days.
I can understand you don't want a change like this for 23.05, but is there a way for me to get cached packages with this PR applied before that? Continuing my bit-for-bit reproducibility quest is painful if I have to rebuild everything from scratch locally.
