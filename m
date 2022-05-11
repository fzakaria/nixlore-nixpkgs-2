From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scipy doesn't build on Darwin
Date: Wed, 11 May 2022 23:17:25 +0000
Message-ID: <170143.c1124375775@nixpkgs.nixlore.dev>
In-Reply-To: <170143@nixpkgs.nixlore.dev>
References: <170143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170143#issuecomment-1124375775
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to disable tests on `x86-64-darwin` so we can work on other issues for ZHF. If anyone wants to debug specific failures in scipy please reply to this issue. It currently causes hundreds of other packages to transitively fail.
