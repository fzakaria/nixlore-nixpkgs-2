From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llvm_11: patch to recognize Genode platform triples
Date: Fri, 12 Feb 2021 15:28:18 +0000
Message-ID: <112278.c778262216@nixpkgs.nixlore.dev>
In-Reply-To: <112278@nixpkgs.nixlore.dev>
References: <112278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112278#issuecomment-778262216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw: If you don't need to push directly to Nixpkgs you could e.g. use git remote set-url --push origin to set the push URL to your fork

If you create you branches from upstream that does not work. Happened to me the last week but thankfully I have a wrapper around git push -f that replaces it with --force-with-lease.
