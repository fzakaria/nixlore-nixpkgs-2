From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqtgraph: skip tests failing on non-x86
Date: Fri, 19 Nov 2021 08:11:12 +0000
Message-ID: <146522.r810909988@nixpkgs.nixlore.dev>
In-Reply-To: <146522@nixpkgs.nixlore.dev>
References: <146522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146522#pullrequestreview-810909988
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/146522

1 package marked as broken and skipped:
tribler

1 package failed to build:
cq-editor

13 packages built:
gnuradio gnuradioMinimal gnuradioPackages.gnuradio inkcut inkscape-extensions.inkcut python38Packages.binwalk-full python38Packages.enamlx python38Packages.pyqtgraph python38Packages.stytra python39Packages.binwalk-full python39Packages.enamlx python39Packages.pyqtgraph python39Packages.stytra
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
