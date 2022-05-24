From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: switch default from gcc10 to gcc11
Date: Tue, 24 May 2022 15:18:02 +0000
Message-ID: <174282.c1136063826@nixpkgs.nixlore.dev>
In-Reply-To: <174282@nixpkgs.nixlore.dev>
References: <174282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174282#issuecomment-1136063826
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested x86_64 linux and had to rebuild a couple hundred or so packages and stdenv.

I don't understand this line.  Oh you meant you rebuilt those because you based on staging?  (as this commit doesn't switch that)

i686-linux couldn't make this recently, but I have a vague memory that the issue has been fixed in the meantime.  I'm already rebuilding wine which I used earlier to run into the problem.
