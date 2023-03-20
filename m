From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-yarn-deps: add `fixup-yarn-lock` command to fixup a yarn.lock
Date: Mon, 20 Mar 2023 19:19:12 +0000
Message-ID: <214062.c1476805561@nixpkgs.nixlore.dev>
In-Reply-To: <214062@nixpkgs.nixlore.dev>
References: <214062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214062#issuecomment-1476805561
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would name the file that contains urlToName function `common.js` so that it is obvious it is used by both scripts

I had originally named it that but changed it when it turned out the only common code was a single function and so I made it a module instead

I'll change the export and stuff to rename back to `common.js` so it's not just a function export anymore
