From: "70m6" <70m6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugfix/bitcoind-enable
Date: Mon, 23 Oct 2023 13:07:40 +0000
Message-ID: <259765.c1775153872@nixpkgs.nixlore.dev>
In-Reply-To: <259765@nixpkgs.nixlore.dev>
References: <259765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259765#issuecomment-1775153872
X-GitHub-Login: 70m6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There's a slight chance that it might break some users configs, which are using a `bitcoind` service but don't have `enable` set to `true`.
> 
> I think it doesn't hurt to add it to the release notes, for that potential one or two people who did this.

okay, added in 23.11's
