From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: pass always -B and -L together to avoid mixing parts of libc
Date: Sat, 19 Feb 2022 21:12:07 +0000
Message-ID: <158047.c1046103764@nixpkgs.nixlore.dev>
In-Reply-To: <158047@nixpkgs.nixlore.dev>
References: <158047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158047#issuecomment-1046103764
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bootstrap from native FHS is at most barely supported and a separate bootstrap. I wouldn't worry about it.

Could we just cut down the comment to say something like "warning, changing the order could break certain bootstraps until libraries are better separated to more does"? I don't want to falsely imply this is a *better* order when I think the rearranging is just a stop-gap fix and the order ought not to matter.
