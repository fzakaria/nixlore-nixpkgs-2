From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redis warns about transparent huge pages support in kernel
Date: Mon, 22 Jun 2020 11:05:28 +0000
Message-ID: <90602.c647447307@nixpkgs.nixlore.dev>
In-Reply-To: <90602@nixpkgs.nixlore.dev>
References: <90602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90602#issuecomment-647447307
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange... when I add `vmOverCommit = true;` to the test I don't see the warning :thinking:
