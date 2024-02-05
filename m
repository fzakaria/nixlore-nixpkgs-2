From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync: sync does not work due to problem regarding /etc/mtab
Date: Mon, 05 Feb 2024 16:10:01 +0000
Message-ID: <258359.c1927345509@nixpkgs.nixlore.dev>
In-Reply-To: <258359@nixpkgs.nixlore.dev>
References: <258359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258359#issuecomment-1927345509
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By "bisect", I don't mean a manual process but rather `git bisect` which is a semi-manual way to find the cause of a regression using git.

You don't need to be familiar with any code in order to do that, you just need to be able to observe the effects of the code and tell git about it.

I'm the opposite; I'm familiar with the buildFHSEnv code but have never used insync and don't intend to do so.
