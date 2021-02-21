From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add label plugin and a font to the initrd
Date: Sun, 21 Feb 2021 16:12:16 +0000
Message-ID: <99011.c782882155@nixpkgs.nixlore.dev>
In-Reply-To: <99011@nixpkgs.nixlore.dev>
References: <99011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99011#issuecomment-782882155
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference is that this PR uses the upstream label plugin, while 3128d14a710efbf6cdfc3f3347b65e34291c5aaa (#84158) uses the label-ft plugin via a patch (6502fffaddbc9e30a2cb5b38ecb3131d1f04144e) that’s still not merged upstream (https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/45). Plus side for label-ft: it uses Freetype directly, so it can get away without pulling in 5 MB of libraries and needing a fontconfig configuration. Minus side: there seems to have been no upstream activity toward merging that for 4 years.
