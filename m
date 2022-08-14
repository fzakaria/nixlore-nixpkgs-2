From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt5: fix build for aarch64-darwin
Date: Sun, 14 Aug 2022 19:41:52 +0000
Message-ID: <186612.c1214437267@nixpkgs.nixlore.dev>
In-Reply-To: <186612@nixpkgs.nixlore.dev>
References: <186612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186612#issuecomment-1214437267
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the three commits (two in the text plus the one in the PR), I was able to build and run a simple PyQt5 app on my aarch64-darwin machine running macOS 12.5. I arbitrarily chose `pkgs.retext`.

But the ultimate problem is with SIP. I've submitted an inquiry to their mailing list pointing out this issue so hopefully they fix it soon. They acted quickly to write a patch for the aarch64-linux issue I reported in a very similar vein once I finally figured out how the mailing list worked. Once that makes it into a release this new patch can be removed. Could you add a comment to that effect?
