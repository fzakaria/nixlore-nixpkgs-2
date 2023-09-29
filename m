From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Fri, 29 Sep 2023 19:22:31 +0000
Message-ID: <256417.c1741378037@nixpkgs.nixlore.dev>
In-Reply-To: <256417@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#issuecomment-1741378037
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to not make the new test here rely on `ulimit -s`, I also created https://github.com/NixOS/nixpkgs/pull/258080 to remove the other use of `ulimit -s`.
