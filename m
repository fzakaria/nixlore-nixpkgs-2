From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.tornado: enable tests, add SuperSandro2000 as maintainer
Date: Sun, 27 Mar 2022 18:05:48 +0000
Message-ID: <165408.c1079985941@nixpkgs.nixlore.dev>
In-Reply-To: <165408@nixpkgs.nixlore.dev>
References: <165408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165408#issuecomment-1079985941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build locally fine but pycurl is currently broken on staging which causes ofborg to fail and I have no clue why.
It is unrelated to 9215ee680573f156412189597827fd6e5744a59b because that builds fine on master and pycurl had no other direct changes.

Going to merge that now before I forget it.
