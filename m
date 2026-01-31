From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `programs.unity3d.enable` option alias to `security.chromiumSuidSandbox.enable`
Date: Sat, 31 Jan 2026 22:31:10 +0000
Message-ID: <153350.c3829485466@nixpkgs.nixlore.dev>
In-Reply-To: <153350@nixpkgs.nixlore.dev>
References: <153350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153350#issuecomment-3829485466
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change was introduced two years ago with seemingly no explanation: 4ee3e8b21dfeaf236b86a0c109953dd809a77e64

That's not quite correct.

This alias existed prior to 4ee3e8b21dfeaf236b86a0c109953dd809a77e64 (#61570) and just moved it out of `nixos/modules/rename.nix`. The history of `programs.unity3d.enable` goes all the way back to 2016: #15793 and then a few months later aliased to `security.chromiumSuidSandbox.enable` in 1e8894f085f0fb9f323058bc7168a9073ef9f6bb.

You can also find some additional details about this in #22513.

Either way, `unity3d` was removed from nixpkgs in 2022 in #177918 and this particularly weird module alias should have been removed as part of that too.
