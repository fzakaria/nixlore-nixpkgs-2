From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/letsencrypt: Obtaining `extraDomainNames` certs fails if nginx default server is configured
Date: Mon, 19 Sep 2022 19:45:57 +0000
Message-ID: <180980.c1251471853@nixpkgs.nixlore.dev>
In-Reply-To: <180980@nixpkgs.nixlore.dev>
References: <180980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180980#issuecomment-1251471853
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. I've gotten some time to look into this. I'm really struggling to understand the problem + proposed solution, but I think the key thing here is that in your situation there is no vhost configured for one or all of the extraDomainNames that you expect to validate via HTTP-01? This feels like expected behaviour, or should I say that not specifying explicit vhosts for HTTP-01 solving has unintentionally worked.

Your workaround looks like the best solution regardless.
