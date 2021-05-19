From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby gems are not reproducible
Date: Wed, 19 May 2021 19:54:08 +0000
Message-ID: <123718.c844422250@nixpkgs.nixlore.dev>
In-Reply-To: <123718@nixpkgs.nixlore.dev>
References: <123718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123718#issuecomment-844422250
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See also: https://r13y.com/

Hopefully #123502 will remove those 2 from the minimal ISO closure altogether. We should still fix the reproducibility of those packages, though, of course ;).

I wonder if this is a regression - I thought asciidoctor (which seems to bring in those 2 dependencies) has been part of the minimal iso for a while, and this issue just recently popped up.
