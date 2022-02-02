From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procdump: enable parallel building
Date: Wed, 02 Feb 2022 18:59:14 +0000
Message-ID: <157816.c1028264786@nixpkgs.nixlore.dev>
In-Reply-To: <157816@nixpkgs.nixlore.dev>
References: <157816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157816#issuecomment-1028264786
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please keep (and use) the template when you submit a pull request. It helps reviewers to know what was (or wasn't) tested already and the motivation behind the PR.

This currently takes between 2 and 6 seconds to build on Hydra, so there would be very little gain to build ProcDump in parallel.

The patch you submitted upstream (thanks for that) should be reviewed and approved before we merge this.
