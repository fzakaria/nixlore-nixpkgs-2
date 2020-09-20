From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] openssh_hpn: fix source
Date: Sun, 20 Sep 2020 22:18:52 +0000
Message-ID: <98344.c695843496@nixpkgs.nixlore.dev>
In-Reply-To: <98344@nixpkgs.nixlore.dev>
References: <98344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98344#issuecomment-695843496
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should cherry-pick the commit from master using (`git cherry-pick -x f8473b1`) so git appends the reference to the cherry-picked commit in the commit message - see https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes for more info
