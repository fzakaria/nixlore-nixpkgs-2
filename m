From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: also use git if deepClone or leaveDotGit is used
Date: Mon, 21 Dec 2020 13:26:42 +0000
Message-ID: <107322.c748972415@nixpkgs.nixlore.dev>
In-Reply-To: <107322@nixpkgs.nixlore.dev>
References: <107322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107322#issuecomment-748972415
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware using fetchgit with deepClone or leaveDotGit is generally discouraged and I have a vague idea why (issues with reproducibility aigainst a changing upstream, right?), but I'm not 100% sure, so if someone could point me in the right direction I'd also add a note about that in the manual.
