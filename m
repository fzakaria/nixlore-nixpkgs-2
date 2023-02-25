From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 770 line incomprehensible error message
Date: Sat, 25 Feb 2023 09:17:29 +0000
Message-ID: <239351.c1604177680@nixpkgs.nixlore.dev>
In-Reply-To: <239351@nixpkgs.nixlore.dev>
References: <239351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239351#issuecomment-1604177680
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Infinite recursion at undefined position` is still better

you are right. i forgot about that!

> > I used `--system i686-linux`, so that is not supported?
> 
> Seems like it for pure musl stdenv.

Yes, the error message should be more specific about the musl part. I also don't know if "pure Linux stdenv" makes sense. Is there an impure one?

> There is nothing nix can do here except compacting the trace output.

That part is already discussed in https://github.com/NixOS/nix/issues/7900.

> Everything else need to be done in nixpkgs.

I see. Please move the issue then.
