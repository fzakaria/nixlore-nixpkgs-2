From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird*: 115.2.0 -> 115.2.1
Date: Wed, 13 Sep 2023 16:42:19 +0000
Message-ID: <254705.c1717972778@nixpkgs.nixlore.dev>
In-Reply-To: <254705@nixpkgs.nixlore.dev>
References: <254705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254705#issuecomment-1717972778
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thunderbird is on a policy where everything gets backported.  Very often the updates get security fixes, though typically they're less practically relevant than for corresponding Firefox version.

But I'm surprised that you ask on patch-version bump.  PR #254215 was major thunderbird upgrade in 23.05 &ndash; but it's again similar reasoning.  The 102.x versions no longer receive updates and start accumulating known vulnerabilities.
