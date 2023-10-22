From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Sun, 22 Oct 2023 18:44:45 +0000
Message-ID: <250805.c1774168986@nixpkgs.nixlore.dev>
In-Reply-To: <250805@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#issuecomment-1774168986
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I have removed all the treewide & documentation changes, and prefixed `__overrideTeXConfig`. I'd really like to see at least `.withPackages` make it by 23.11, since its behaviour can be stabilized right away. We can keep discussing `__overrideTeXConfig` as we go along.

(We need more reviewers! The three of us are not enough to keep a reliable pace...)
