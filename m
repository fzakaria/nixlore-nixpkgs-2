From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] timescaledb: add patch for CVE-2023-25149
Date: Tue, 11 Apr 2023 18:09:39 +0000
Message-ID: <224816.r1379815913@nixpkgs.nixlore.dev>
In-Reply-To: <224816@nixpkgs.nixlore.dev>
References: <224816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224816#pullrequestreview-1379815913
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good to me, no new build failures.

Result of `nixpkgs-review pr 224816` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- postgresql11Packages.timescaledb
- postgresql15Packages.timescaledb

  3 packages built:

- postgresql12Packages.timescaledb
- postgresql13Packages.timescaledb
- postgresqlPackages.timescaledb (postgresql14Packages.timescaledb)

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
