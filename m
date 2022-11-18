From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yabridge and yabridgectl 4.0.2 not propagated? (still 3.8.1, out of date)
Date: Fri, 18 Nov 2022 00:58:59 +0000
Message-ID: <201702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201702
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: ``yabridge``

current version: 3.8.1
desired version: 4.0.2

###### Notify maintainers

maintainers: @kira-bruneau

###### Note for maintainers

Please tag this issue in your PR.

###### Further notes

I haven't thoroughly searched the chain of evaluation, so it is possible that this is something I just don't understand in nixpkgs- but if I install yabridge from nixos-unstable at ``2f0c3be57c348f4cfd8820f2d189e29a685d9c41`` then I get yabridge 3.8.1. You can see this occurring if you try using the home-manager module from [my flake](https://github.com/the-argus/audio-plugins-nix). Both are 3.8.1.
This is also holds true for nixpkgs-unstable at ``fd54651f5ffb4a36e8463e0c327a78442b26cbe7``, a more recent commit.

This should not be the case after [PR #181135](https://github.com/NixOS/nixpkgs/pull/181135) was merged. It doesn't seem to have taken effect.

###### Ramblings of an insane person

I *swear* that my flake was broken during development, and I had to use 4.0.2 for it to work. I can't find evidence of this anywhere in my commit history... but I think 4.0.2 was working at some point.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201702
