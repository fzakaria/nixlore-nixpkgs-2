From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pygments: add patch for CVE-2021-27291
Date: Sat, 27 Mar 2021 17:26:55 +0000
Message-ID: <117810.c808765953@nixpkgs.nixlore.dev>
In-Reply-To: <117810@nixpkgs.nixlore.dev>
References: <117810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117810#issuecomment-808765953
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably add `knownVulnerabilities` to `python2Packages.pygments` (`pkgs/development/python-modules/pygments/2_5.nix`.

Everything else lgtm.
