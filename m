From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse: 1.34.0 -> 1.35.0
Date: Wed, 02 Jun 2021 22:01:56 +0000
Message-ID: <124407.c853412369@nixpkgs.nixlore.dev>
In-Reply-To: <124407@nixpkgs.nixlore.dev>
References: <124407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124407#issuecomment-853412369
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI back when I updated matrix-synapse, I had a "backport-by-default" policy. I'll try to briefly explain the why: synapse regularly has CVEs that have to be patched and those are usually released on new minors. From my experience it's less painful to have regular updates rather than a "big" update when it's necessary.

Also, there were non-trivial infra changes in the past that made synapse upgrades mandatory under certain circumstances, see for instance https://github.com/matrix-org/synapse/blob/develop/UPGRADE.rst#3pid-verification-changes.

cc @domenkozar for the `The process '/usr/bin/git' failed with exit code 1`-error. Not sure what's that about :)
