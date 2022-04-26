From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase: add support for Amazon Redshift
Date: Tue, 26 Apr 2022 07:59:32 +0000
Message-ID: <150966.c1109475591@nixpkgs.nixlore.dev>
In-Reply-To: <150966@nixpkgs.nixlore.dev>
References: <150966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150966#issuecomment-1109475591
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just force-pushed to this branch:
* @timokau I split in 3 commits as you suggested, I agree it's cleaner
* added `4.2` in the description as suggested

@timokau I don't feel confident being maintainer of `liquibase` package because I don't understand most of what's going on in this package :sweat_smile: Also I don't use it much

@roberth I did it that way for consistency with other `_jdbc` packages, in my opinion consistency in a sub-part of the codebase is more important, but if it's blocking for merge I will change it (only for the 2 new packages as it would be a breaking change for others I think), please let me know
