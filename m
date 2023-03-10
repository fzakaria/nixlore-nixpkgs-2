From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pufferpanel: 2.2.0 -> v2.6.6
Date: Fri, 10 Mar 2023 14:09:23 +0000
Message-ID: <220407.c1463857773@nixpkgs.nixlore.dev>
In-Reply-To: <220407@nixpkgs.nixlore.dev>
References: <220407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220407#issuecomment-1463857773
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't be targeting `staging` since it's such a small, isolated rebuild. [Here's some things `staging` is used for](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+base%3Astaging).

(Have a look at the [nixpk.gs](https://nixpk.gs/pr-tracker.html?pr=220407) page for how the branches update. It's not merging directly into what anyone should be using.)

I'll see if I can retarget it myself now to avoid another back-to-back on just this.
