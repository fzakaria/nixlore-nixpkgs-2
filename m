From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Thu, 16 Feb 2023 03:02:52 +0000
Message-ID: <212712.c1432419423@nixpkgs.nixlore.dev>
In-Reply-To: <212712@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#issuecomment-1432419423
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the reason to keep bitwarden-bin around?

@dotlambda From the PR desc: “Keep the bin-based build around since some may prefer that, and this is also an important package for many to have working and up-to-date.”

My thought is that the -bin build would go away eventually unless maintaining the source build shows to be an undue burden. Either way, I’m happy to drop it now if that’s preferred.
