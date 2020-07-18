From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rspamd: add sandbox
Date: Sat, 18 Jul 2020 06:13:24 +0000
Message-ID: <93293.c660434702@nixpkgs.nixlore.dev>
In-Reply-To: <93293@nixpkgs.nixlore.dev>
References: <93293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93293#issuecomment-660434702
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > They need to be readable by the rspamd user.
> 
> Is that a new requirement created by this PR? I was under the impression that it needs to be this way since, like, forever.

I have not tested but I saw that this pr changes from letting the service them-self dropping privileges to starting as a user in the first place. Some services take the opportunity to read secret files before dropping privileges. If that is not the case ignore my comment.
