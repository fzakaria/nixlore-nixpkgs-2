From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] github-runner: 2.303.0 -> 2.304.0
Date: Tue, 06 Jun 2023 18:16:27 +0000
Message-ID: <229169.c1579243362@nixpkgs.nixlore.dev>
In-Reply-To: <229169@nixpkgs.nixlore.dev>
References: <229169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229169#issuecomment-1579243362
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs new checksum logic sadly.  `.git` is not binary deterministic.  I tried a simple backport and got other errors.  A simple fix might be to remove `leaveDotGit` for 22.11?  I don't think I will have time to investigate further before 22.11 is EOL.
