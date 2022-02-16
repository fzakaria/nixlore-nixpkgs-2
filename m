From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ng mail-fetching broken
Date: Wed, 16 Feb 2022 23:16:36 +0000
Message-ID: <160376.c1042401050@nixpkgs.nixlore.dev>
In-Reply-To: <160376@nixpkgs.nixlore.dev>
References: <160376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160376#issuecomment-1042401050
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah sorry, I must have overlooked that part. 

> I could create a PR overriding the used imap-tools version - is that the way to go?

Yes, I'd think so. At least for now. For the long run, we'd need to update the dependency on paperless.
