From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgithub: support for sparse checkouts
Date: Fri, 19 Feb 2021 16:43:39 +0000
Message-ID: <113689.c782194066@nixpkgs.nixlore.dev>
In-Reply-To: <113689@nixpkgs.nixlore.dev>
References: <113689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113689#issuecomment-782194066
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather support `git sparse-checkout` in `fetchgit`, be it slower or not, than further increase the complexety of `fetchFromGitHub` with essentially a third way of fetching stuff from GitHub which uses a non-obvious method under non-obvious circumstances.
