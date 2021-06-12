From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A headless librsvg so servers/clis don't depend on NixOS environment.noXlibs
Date: Sat, 12 Jun 2021 08:03:57 +0000
Message-ID: <126611.c860018284@nixpkgs.nixlore.dev>
In-Reply-To: <126611@nixpkgs.nixlore.dev>
References: <126611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126611#issuecomment-860018284
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe one day we'll provide a binary cache that lets you run a server with `environment.noXlibs`... I can dream.

Make it happen :)
I know @arianvp is also interested in optimizing for servers.

Note that this issue doesn't do much to improve server runtime closure _sizes_ because `sphinx` is typically a build tool that doesn't end up in the output. It does reduce the _build_ closure size and therefore also the number of rebuilds. Of course it also benefits developers of projects that use sphinx.
