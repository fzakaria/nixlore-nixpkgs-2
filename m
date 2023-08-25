From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: mesa on darwin
Date: Fri, 25 Aug 2023 06:11:13 +0000
Message-ID: <233265.c1692819386@nixpkgs.nixlore.dev>
In-Reply-To: <233265@nixpkgs.nixlore.dev>
References: <233265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233265#issuecomment-1692819386
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libGL` package is theoretically already meant to basically be this, but even on Darwin it relies on Mesa stub stuff that is broken right now.

I think it would be great to have packages generally depend on something that supplies the native GL implementation rather than `mesa` directly. Though I'd also like it if `mesa` built on Darwin just on general principles, even if it usually shouldn't be used.
