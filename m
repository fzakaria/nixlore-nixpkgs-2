From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Fri, 13 May 2022 19:10:35 +0000
Message-ID: <172749.c1126364442@nixpkgs.nixlore.dev>
In-Reply-To: <172749@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1126364442
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep getting bogged down in figuring out the libtexpdf and compat53 stuff. I'm going to exclude them from this change for now. I can workaround the libtexpdf thing with a doCheck override for the moment and the compat53 thing should be excluded from this change anyway I think.
