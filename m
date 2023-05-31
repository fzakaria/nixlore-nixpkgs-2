From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an authentication plugin to cyrus sasl for XOAUTH2
Date: Wed, 31 May 2023 07:01:47 +0000
Message-ID: <108480.c1569606458@nixpkgs.nixlore.dev>
In-Reply-To: <108480@nixpkgs.nixlore.dev>
References: <108480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108480#issuecomment-1569606458
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this in a wrapper of `isync`/`mbsync`, as can be seen in [my configuration](https://github.com/wentasah/nix-conf/blob/abe120de608abc81adda5513345bfe1e0985ba61/modules/mail.nix). 

It would be good idea to integrate this directly into `isync` expression, as `withCyrusSaslXoauth2` parameter. I'll look at that.
