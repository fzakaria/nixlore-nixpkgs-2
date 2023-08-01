From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: init at 1.12.2
Date: Tue, 01 Aug 2023 22:36:23 +0000
Message-ID: <241997.c1661191048@nixpkgs.nixlore.dev>
In-Reply-To: <241997@nixpkgs.nixlore.dev>
References: <241997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241997#issuecomment-1661191048
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > need to rebase on master and nixpkgs-fmt
> 
> Need to fix the `callPackage`'s

Yeah it's missing a dependency that is on current master branch and not on yours. Just rebase the existing branch on latest from master.
