From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-yarn-deps: add `fixup-yarn-lock` command to fixup a yarn.lock
Date: Wed, 15 Mar 2023 21:50:39 +0000
Message-ID: <214062.c1470891961@nixpkgs.nixlore.dev>
In-Reply-To: <214062@nixpkgs.nixlore.dev>
References: <214062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214062#issuecomment-1470891961
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That last push contained a minor change that made sure the lockfile being fixed up gets written back to that same lockfile (rather than just `yarn.lock`)

@ofborg eval
