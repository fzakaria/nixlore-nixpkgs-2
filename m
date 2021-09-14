From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Tue, 14 Sep 2021 02:04:59 +0000
Message-ID: <127790.r753392874@nixpkgs.nixlore.dev>
In-Reply-To: <127790@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#pullrequestreview-753392874
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Everything looks great and it all tests fine for me (in pure shell). I suggest one final change to cleanup the git history a bit and squash everything down to two commits:

1. the improved BIOC release logic;
2. the fixes to enable pure shell
