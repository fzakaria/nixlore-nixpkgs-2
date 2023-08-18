From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tidal-hifi: 5.5.0 -> 5.6.0
Date: Fri, 18 Aug 2023 17:58:30 +0000
Message-ID: <249018.c1684250548@nixpkgs.nixlore.dev>
In-Reply-To: <249018@nixpkgs.nixlore.dev>
References: <249018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249018#issuecomment-1684250548
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply. Been quite busy.

> Are pull requests supposed to be made to nixpkgs/nixos-unstable, nixpkgs-unstable, or master? The CONTRIBUTING.md only mentions how to handle release branches for backporting.

Changes made to the unstable channel go through `master`.
See "Flow of merged pull requests" in the [`CONTRIBUTIONS.md`](https://github.com/NixOS/nixpkgs/blob/2f4e3f6fa553264d3b8bcf4d3561c0134b625afa/CONTRIBUTING.md#flow-of-merged-pull-requests) and https://nixos.org/manual/nixpkgs/stable/

Let me know if you have any thoughts on how to make it clearer :)

> Why does the unstable channel seem to be at tidal-hifi 5.5.0? The master branch (I assumed where PRs are supposed to be made, and rebase from) is at 5.1.0, which is why I'm confused about the conflict.

I double-checked this now.
You just had an outdated master branch from mid-June (before you force-pushed and rebased).

---

Anyhow!
Thank you very much and welcome to nixpkgs :)
