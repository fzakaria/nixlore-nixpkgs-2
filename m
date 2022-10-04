From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: build with Go 1.18 instead of 1.17
Date: Tue, 04 Oct 2022 23:01:02 +0000
Message-ID: <194495.c1267696306@nixpkgs.nixlore.dev>
In-Reply-To: <194495@nixpkgs.nixlore.dev>
References: <194495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194495#issuecomment-1267696306
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I see in the release notes here https://docs.influxdata.com/enterprise_influxdb/v1.10/about-the-project/release-notes-changelog/#maintenance-updates we probably needs at least 1.10.0.

I tried the upgrade but it looks like we need the flux library like for the InfluxDB 2 so we will need to a bit a refactoring if upgrading is what we want.

For the time being I marked the package as broken on Darwin.
