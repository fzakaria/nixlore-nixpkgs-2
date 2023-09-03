From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Sun, 03 Sep 2023 11:08:38 +0000
Message-ID: <250963.c1704197695@nixpkgs.nixlore.dev>
In-Reply-To: <250963@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#issuecomment-1704197695
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased against new `texlive.bin.core` changes. I decided to flip the switch: there is no scenario without `texlive.pkgs`, so I made that official in the docs and applied the relevant in the rest of the tree. I also added a fix to make `texlive.combine` vaguely aware of `outputSpecified` – but that would be a new usage, so it will most likely be superseded by `withPackages`.

(I am also curious to see the *actual* evaluation report against the latest master.)
