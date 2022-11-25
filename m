From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Fri, 25 Nov 2022 00:33:05 +0000
Message-ID: <176950.c1326913626@nixpkgs.nixlore.dev>
In-Reply-To: <176950@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#issuecomment-1326913626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are tests required? How to implement them best? (e.g. private repo with public access token at gitlab.com, ad-hoc test VMs with preconfigured gitlab instance?)

We don't have tests for most other more complex fetchers and I think a VM test is overkill.

> Is documentation required? (But there is no documentation on the private repo support for fetchFromGitHub either)

It would be nice to have it otherwise other people don't know how to use it.
