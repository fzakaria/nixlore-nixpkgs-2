From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: fix `checkMetaRecursively` option
Date: Fri, 14 Oct 2022 13:44:55 +0000
Message-ID: <195120.c1279031071@nixpkgs.nixlore.dev>
In-Reply-To: <195120@nixpkgs.nixlore.dev>
References: <195120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195120#issuecomment-1279031071
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, actually removing the option (and presumably making it the default behaviour) is a whole other set of changes/discussion/benchmarks/etc. that's out of scope for this fix for the infinite recursion in the type check.
