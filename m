From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch xml2 to debian repo
Date: Sat, 11 Jul 2020 05:20:47 +0000
Message-ID: <92909.c656992833@nixpkgs.nixlore.dev>
In-Reply-To: <92909@nixpkgs.nixlore.dev>
References: <92909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92909#issuecomment-656992833
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving some thoughts I left on IRC.
```
 <samueldr> I'm plenty comfortable with the source of xml2 being fetched from archive.org
 <samueldr> the hash is the same
 <samueldr> in fact, more comfortable than an arbitrary repo cloner
 <samueldr> now, what might be a better source with the optics of getting bug fixes is whatever debian is doing
 <samueldr> https://tracker.debian.org/pkg/xml2 -> https://salsa.debian.org/debian/xml2
 <samueldr> though other than an added manpage, it looks like the source is unchanged and unpatched
```
IMO, if archive.org becomes an issue, it could be changed to the debian.org repo. Or any other known trustable mirror for code. (Ideally using the exact same tarball as the release did)
