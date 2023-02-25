From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 770 line incomprehensible error message
Date: Sat, 25 Feb 2023 10:38:38 +0000
Message-ID: <239351.c1604177692@nixpkgs.nixlore.dev>
In-Reply-To: <239351@nixpkgs.nixlore.dev>
References: <239351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239351#issuecomment-1604177692
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I used `--system i686-linux`, so that is not supported?
> > 
> > 
> > Seems like it for pure musl stdenv.
> 
> Yes, the error message should be more specific about the musl part. I also don't know if "pure Linux stdenv" makes sense. Is there an impure one?

Yes, "impure" stdenv is built from a compiler installed on user's system (as opposed to be coming from bootstrap binaries).
