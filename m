From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd.service doesn't start anymore
Date: Wed, 15 May 2024 02:11:48 +0000
Message-ID: <233948.c2111453298@nixpkgs.nixlore.dev>
In-Reply-To: <233948@nixpkgs.nixlore.dev>
References: <233948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233948#issuecomment-2111453298
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this issue. Can you share your sssd configs?
Also, you seem to be using a very outdated nixpkgs-unstable from May 2023. Did you try updating to either nixos-23.11 or the latest nixos-unstable?
```
commit f91ee3065de91a3531329a674a45ddcb3467a650 (HEAD)
Merge: 3a1b5769ad4e 729a169debd0
Author: Weijia Wang <9713184+wegank@users.noreply.github.com>
Date:   Wed May 24 16:37:59 2023 +0300

    Merge pull request #233806 from wegank/edge-bump

    microsoft-edge: 113.0.1774.42 -> 113.0.1774.50
```
