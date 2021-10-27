From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dunst: regression from #142716
Date: Wed, 27 Oct 2021 09:33:15 +0000
Message-ID: <143043.c952727232@nixpkgs.nixlore.dev>
In-Reply-To: <143043@nixpkgs.nixlore.dev>
References: <143043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143043#issuecomment-952727232
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so from the command line I can avoid the core dump if I pass a `-config` option. But thats odd, because the home manager module also passed it I think.
