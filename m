From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09: allow hardware.u2f to be superfluously set, to ease staged migrations
Date: Tue, 22 Sep 2020 11:03:22 +0000
Message-ID: <98456.c696651225@nixpkgs.nixlore.dev>
In-Reply-To: <98456@nixpkgs.nixlore.dev>
References: <98456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98456#issuecomment-696651225
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is desirable - it creates much more git noise when changing mkSuperfluousOptionModule to mkRemovedOptionModule.

Yes, that makes sense.

> If you can't migrate all your machines at once, can't you just check for the nixpkgs version in your configuration code, and set it optionally, depending on (pkgs.lib.versionOlder pkgs.lib.version "20.09")?

Yes. It'd be nice if nixpkgs did this where appropriate, but I agree the downsides of introducing mkSuperfluousOptionModule aren't worth the benefits.

Thanks for the suggested workaround.

I'll close this.
