From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New functions for pkgs.haskell.lib
Date: Thu, 25 May 2023 13:03:53 +0000
Message-ID: <225945.c1562873243@nixpkgs.nixlore.dev>
In-Reply-To: <225945@nixpkgs.nixlore.dev>
References: <225945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225945#issuecomment-1562873243
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I didn't like in shellFor was that it created a shell.

That's why I suggested

> Maybe some of the internals of shellFor could be factored out into separate functions?

If I remember correctly, the internals of `shellFor` basically do what you're requesting.  Factoring them out seems like a reasonable path forward.

> I got used to [devshell](https://github.com/numtide/devshell) and didn't find an elegant way to combine a shellFor and a devshell

I'm not sure what `devshell` is, but guessing from the name of the repo, it sounds like it might be a reasonable request to be able to pass a `mkShell` environment to `devshell`.  Maybe it would make more sense to open up an issue on `devshell`?
