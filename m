From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed TimescaleDB License Information
Date: Tue, 07 Mar 2023 03:49:12 +0000
Message-ID: <219826.r1327558605@nixpkgs.nixlore.dev>
In-Reply-To: <219826@nixpkgs.nixlore.dev>
References: <219826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219826#pullrequestreview-1327558605
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

note: I am not a psql maintainer

Hi! Thanks for noticing that license violation and filing a PR to fix it :eyes: 
I tried to provide some generic (read: not specific to psql) suggestions.

Also, please make sure your commit message follows the format outlined in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

E.g. something like
`postgresqlPackages.timescaledb: fix licence, split oss and unfree version`

But again, that's probably best for the psql maintainers in charge to decide :)
