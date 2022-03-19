From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add a patch to fix Docker buildkit when using ZFS graph driver.
Date: Sat, 19 Mar 2022 21:54:46 +0000
Message-ID: <163475.c1073117691@nixpkgs.nixlore.dev>
In-Reply-To: <163475@nixpkgs.nixlore.dev>
References: <163475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163475#issuecomment-1073117691
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaen Could you change the PR to use `fetchpatch` instead (either on the PR or commit) to make it easier to track this, as well as change the comment to reference the PR? Then it's good to go from my view.

I'm generally wary of bringing in patches into software like this, but given how common using ZFS on nix is, I'm not opposed here.
