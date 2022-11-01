From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxquota: 4.06 -> 4.09
Date: Tue, 01 Nov 2022 11:36:35 +0000
Message-ID: <192567.r1163199292@nixpkgs.nixlore.dev>
In-Reply-To: <192567@nixpkgs.nixlore.dev>
References: <192567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192567#pullrequestreview-1163199292
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 192567` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- quota (linuxquota)
- unixtools.quota
- xfstests

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

unixtools.quota:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
