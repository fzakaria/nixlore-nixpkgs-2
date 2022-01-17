From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb attribute should refer to a newer version
Date: Mon, 17 Jan 2022 06:35:31 +0000
Message-ID: <155121.c1014185885@nixpkgs.nixlore.dev>
In-Reply-To: <155121@nixpkgs.nixlore.dev>
References: <155121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155121#issuecomment-1014185885
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's unfortunately not that easy due to mongo databases not being compatible between 3.x and 4.2, and 4.2 is the only nixpkgs derivation that uses the new version of scons.
> 
> That means it is especially important that people start putting in some effort to get this migration going.

 Currently, only >= v4.0 is not EOL'ed, so no big deal, still I wanted to mark as deprecated and leave v4.0, v4.2 and newer versions, but it does not get much attention in nixpkgs (maybe because license+cache?).
 
 I tried to init 4.4 and 5.0 but without lucky, if anyone wants to help https://github.com/NixOS/nixpkgs/pull/146324.
