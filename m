From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.14.1 -> 0.15.0
Date: Sun, 04 Jul 2021 01:38:01 +0000
Message-ID: <129191.c873497781@nixpkgs.nixlore.dev>
In-Reply-To: <129191@nixpkgs.nixlore.dev>
References: <129191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129191#issuecomment-873497781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The listed maintainers both have a burden to actually maintain the package (for example by getting notified/pinged/cc'd on every single issue involving the package) and have the privilege of choosing how the Nix code looks.

That is not happening for a vast majority of the packages. Most packages are being maintained by the very active contributors which are not everywhere maintainer because it does not scale. We are not yet dropping inactive maintainers and the barrier to entry to become a maintainer is very low which usually means if people drop nixpkgs/NixOS or stop using the package the packages they added are left behind.

> You seem to be suggesting that being listed as a maintainer of a package is essentially meaningless

Yes, in practice it does not mean to much for most leaf packages.

> For as long as I have contributed to the project it has been the case that reformatting a derivation that you do not "own" (i.e. explicitly maintain) is considered in poor taste / to be avoided.

If you take a look at the packages I maintain I mostly just added myself to those packages because I use them and they where not regularly updated. I then cleaned them up and reformatted them no questions asked.

> Reformatting stuff detracts from the goal of your PR. If you are dead set on changing how the package was written, then just put that in a separate commit.

I am not arguing over this anymore. If you feel like fixing something drive by I am fine with it and if not and it is not a pressing issue it can be left like it is. If you are not reformatting a 500 line file you can also reformat it in the same commit. If you are changing 5 little things in 5 commits I sometimes just squash it to reduce the commit count.

---

I personally would have just merged this PR. If someone already did the work of improving a package I am happily merging it most of the time. One exception is if the improved part is still not up to standards. I like to do it properly or not touch those parts of a package in the first place.
