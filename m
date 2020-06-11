From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix building of emacsWithPackages not findind subdirs.el
Date: Thu, 11 Jun 2020 15:52:08 +0000
Message-ID: <89351.c642762198@nixpkgs.nixlore.dev>
In-Reply-To: <89351@nixpkgs.nixlore.dev>
References: <89351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89351#issuecomment-642762198
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't hurt since we put the site-lisp in $deps, not $emacs.
