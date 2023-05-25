From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb_toolkit 1.14.0 -> 1.16.0
Date: Thu, 25 May 2023 08:16:46 +0000
Message-ID: <231265.c1562481437@nixpkgs.nixlore.dev>
In-Reply-To: <231265@nixpkgs.nixlore.dev>
References: <231265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231265#issuecomment-1562481437
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah same for aarch64. The upstream repo say they regularly check it on darwin but I don't see any evidence of that for this specific version since they do it on their local machines rather than in CI.

Personally I don't mind either way between marking broken on darwin or reverting (as long as `1.14.0` still builds fine on darwin)

Might also be worth reaching out to upstream to work out why this is happening?
