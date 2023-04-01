From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2022.20221227 -> 2022-final
Date: Sat, 01 Apr 2023 13:02:26 +0000
Message-ID: <222258.r1367858667@nixpkgs.nixlore.dev>
In-Reply-To: <222258@nixpkgs.nixlore.dev>
References: <222258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222258#pullrequestreview-1367858667
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course we forgot to change `extraVersion` at the bottom of `default.nix`. Right now texlive's version is stuck at the snapshot day (even though the packages are from final). Let's not change this now, of course, not while Po4a depends on texlive.
