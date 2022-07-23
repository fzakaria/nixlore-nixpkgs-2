From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grails: 5.1.7 -> 5.1.9
Date: Sat, 23 Jul 2022 18:50:01 +0000
Message-ID: <182617.c1193171786@nixpkgs.nixlore.dev>
In-Reply-To: <182617@nixpkgs.nixlore.dev>
References: <182617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182617#issuecomment-1193171786
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto-backport won't work on this PR as I've added a `grails: mark as sourceProvenance binaryBytecode` commit which 22.05 won't like. I think it'd be best to manually cherry-pick this PR's first commit onto the 5.1.6 -> 5.1.7 PR that gets produced.
