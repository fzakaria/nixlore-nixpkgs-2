From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskonaut: init at 0.3.0
Date: Thu, 25 Jun 2020 13:43:30 +0000
Message-ID: <91460.r437495436@nixpkgs.nixlore.dev>
In-Reply-To: <91460@nixpkgs.nixlore.dev>
References: <91460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91460#pullrequestreview-437495436
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I added some suggested changes. Tests fail here as well, but there was an upstream issue for that:

https://github.com/imsnif/diskonaut/issues/42

Until the next release, you can [fetchpatch](https://nixos.org/nixpkgs/manual/#sec-patches) this patch:

https://github.com/imsnif/diskonaut/commit/e94f9b942d8928b7993351a4109cfcef03055d2f.diff

It would also be good to add a comment above the patch with a reference to [the PR](https://github.com/imsnif/diskonaut/pull/43) saying that it can be removed after the next version bump.
