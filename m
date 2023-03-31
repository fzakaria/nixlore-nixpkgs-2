From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-22.11] qtile: add more options to NixOS module and expose unwrapped package
Date: Fri, 31 Mar 2023 23:36:16 +0000
Message-ID: <223464.c1492722058@nixpkgs.nixlore.dev>
In-Reply-To: <223464@nixpkgs.nixlore.dev>
References: <223464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223464#issuecomment-1492722058
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it looks like docs are supposed to get built by a GitHub Action for all PRs ... targetting `master` (I knew I thought they were supposed to be built on PRs)

I'll probably fix that Action to build for PRs targetting `release-*` branches too so that we don't have trouble like this again
