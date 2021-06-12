From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: add __NIX_ARGV0 promise for interpreted shebang scripts
Date: Sat, 12 Jun 2021 08:28:54 +0000
Message-ID: <126248.c860021016@nixpkgs.nixlore.dev>
In-Reply-To: <126248@nixpkgs.nixlore.dev>
References: <126248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126248#issuecomment-860021016
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`execve` is a system call, so the shebang parsing and interpreter invocation happen in the kernel and you don't see another system call.

I'm not sure what you mean by "the zeroth argument gets skipped". In any case, the kernel certainly doesn't know about bash.
