From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Wed, 04 Oct 2023 19:43:03 +0000
Message-ID: <258301.r1658362506@nixpkgs.nixlore.dev>
In-Reply-To: <258301@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#pullrequestreview-1658362506
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've force-pushed some minor style changes, nothing functionality-related. I hope you don't mind.

Quite recently a new system for managing packages was introduced where stuff is supposed to be put under `pkgs/by-name/<first-two-letters-of-package-name>/<package>` instead (see explanation [here](https://github.com/NixOS/nixpkgs/blob/1486c62d2c0b3b06e9d9778bca88769e5ac11131/pkgs/by-name/README.md)). I've been too busy to really follow when it should be used and what its limitations are, but I *think* now that we're using `pkgs.darwin.apple_sdk_11_0.callPackage` for Darwin support instead of the regular `pkgs.callPackage`, we need to stick with the "old" `pkgs/<categories>/<package>` system? That's how I understand the limitations section of the readme? So AFAICT, this is done.

---

I can't run `nixpkgs-review` on the hardware I'm currently stuck on, but I've built it on aarch64-linux and tested it under Wayland. `yad` dialogue also works. LGTM, though I have no merge permissions & am now a co-committer.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
