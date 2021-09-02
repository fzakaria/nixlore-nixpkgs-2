From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration: move all code to main function
Date: Thu, 02 Sep 2021 14:27:45 +0000
Message-ID: <136478.c911746425@nixpkgs.nixlore.dev>
In-Reply-To: <136478@nixpkgs.nixlore.dev>
References: <136478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136478#issuecomment-911746425
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to keep this refactoring identical except for the fact that I removed most of the global variable. I don't want to expand the scope of this PR to keep it small and do other improvements in future PRs.
