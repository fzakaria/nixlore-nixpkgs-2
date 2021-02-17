From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shebangs of some perl packages have several duplicates
Date: Wed, 17 Feb 2021 21:11:05 +0000
Message-ID: <113330.c780855698@nixpkgs.nixlore.dev>
In-Reply-To: <113330@nixpkgs.nixlore.dev>
References: <113330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113330#issuecomment-780855698
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I can deduplicate `PERL5LIB` in `builder.sh` to start. But I am stuck on testing. @veprbl how can I test my patch without rebuilding Perl itself? I am trying to override `builder` just for `PerlTidy`, but I am not getting anywhere. Is it even possible?
