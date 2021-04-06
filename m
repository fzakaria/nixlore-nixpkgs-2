From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.futhark: mark as no longer broken
Date: Tue, 06 Apr 2021 14:08:54 +0000
Message-ID: <118659.c814151340@nixpkgs.nixlore.dev>
In-Reply-To: <118659@nixpkgs.nixlore.dev>
References: <118659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118659#issuecomment-814151340
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking up on this!

* [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) mandates a commit message like `<pkg>: <change>`, could you please amend so the message is something like `haskellPackages.futhark: mark as no longer broken`?
* This PR needs to go to `haskell-updates`, so `hackage2nix` picks up on the changed configuration and can regenerate the package set properly. Could you change the target branch of the PR?
* Can you umark `shake-futhark` as well? Seems to be unbroken as well now.
