From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add inPureEvalMode
Date: Sat, 07 May 2022 12:23:14 +0000
Message-ID: <157480.c1120200860@nixpkgs.nixlore.dev>
In-Reply-To: <157480@nixpkgs.nixlore.dev>
References: <157480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157480#issuecomment-1120200860
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This implementation looks good as a starting point.
> 
> However, I think this information should be exposed by Nix directly, rather than having to be detected based on a non-obvious property of `builtins`.

My 2c: we can have this merged as-is, and once it is implemented in Nix we can conditionally use the value from Nix itself (since we will still need to maintain backwards compatibility for some time).
