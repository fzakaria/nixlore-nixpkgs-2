From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: generalize from merge-staging
Date: Wed, 30 Jun 2021 17:14:20 +0000
Message-ID: <128300.c871585671@nixpkgs.nixlore.dev>
In-Reply-To: <128300@nixpkgs.nixlore.dev>
References: <128300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128300#issuecomment-871585671
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a) Remove the haskell-updates listing from this pr and create a second file with another rhythm.

Instead of domain specific files, what about just having different files which are denoted by their frequency (e.g. `daily-merges.yml`, `six-hour-merges.yml`)?
As new workflows arise, then the ecosystem can just choose the related period.
