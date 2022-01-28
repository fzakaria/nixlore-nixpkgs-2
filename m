From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: make it use SUID wrapped version of unix_ckpwd
Date: Fri, 28 Jan 2022 10:43:59 +0000
Message-ID: <156974.c1024093886@nixpkgs.nixlore.dev>
In-Reply-To: <156974@nixpkgs.nixlore.dev>
References: <156974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156974#issuecomment-1024093886
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might at least look for other very-important (or unlikely-to-break) changes in `master..staging`.  Since the rebuild amount of this is > 50% anyway, it can't possibly be quick, at least not without "hacks" like `system.replaceRuntimeDependencies`.

People can roll back; that doesn't seem terribly surprising on "-unstable" (though I really am sorry for this).

I'm also not clear about if this PR is sufficiently confirmed or we rather revert.
