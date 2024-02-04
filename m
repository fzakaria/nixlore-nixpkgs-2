From: "Prn-Ice" <Prn-Ice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Couldn't open links in vscode/ium-fhs with Brave Browser in KDE Plasma.
Date: Sun, 04 Feb 2024 11:58:17 +0000
Message-ID: <258464.c1925722907@nixpkgs.nixlore.dev>
In-Reply-To: <258464@nixpkgs.nixlore.dev>
References: <258464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258464#issuecomment-1925722907
X-GitHub-Login: Prn-Ice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember to restart after adding this, learnt that the hard way.

> For anyone with this issue, here is fix: `xdg.portal = { enable = true; xdgOpenUsePortal = true; };`
