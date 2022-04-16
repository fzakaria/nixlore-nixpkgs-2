From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase: add support for Amazon Redshift
Date: Sat, 16 Apr 2022 12:03:09 +0000
Message-ID: <150966.r943850606@nixpkgs.nixlore.dev>
In-Reply-To: <150966@nixpkgs.nixlore.dev>
References: <150966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150966#pullrequestreview-943850606
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good! For consistency with our [contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), could you split this into 3 commits?

- `redshift_jdbc: init at 2.1.0.3`
- `liguibase-redshift-extension: init at 4.8.0`
- `liquibase: add support for Amazon Redshift`

Unfortunately liquibase does not have a maintainer right now. Would you be willing to take over maintenance? Until then, maybe @roberth has an opinion on this (based on the commit history).
