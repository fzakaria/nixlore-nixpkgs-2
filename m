From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Sat, 30 Apr 2022 11:32:55 +0000
Message-ID: <168113.c1113972234@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1113972234
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep, still waiting for `pandoc` to build...

Finally finished.  It tried to remove the `language=""` attributes from all the `<programlisting>` tags, which I assume is not something I ought to commit?  So I committed only the lines added.  I guess we'll see if CI is okay with that.
