From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: move {locate,updatedb} to a separate $locate output
Date: Thu, 24 Mar 2022 17:51:47 +0000
Message-ID: <165492.c1077886932@nixpkgs.nixlore.dev>
In-Reply-To: <165492@nixpkgs.nixlore.dev>
References: <165492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165492#issuecomment-1077886932
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems good to me... and the subsidiary output should be less controversial/opinionated than eliminating locate entirely. Could pursue changing the default for `services.locate.package` next, but there will be a fallback available for those who want it.
I've never worked on a package that has such extensive rebuild implications though. Can we get a report from hydra on whether the rebuilt stdenv goes through, or the build failure stats before/after this change?
