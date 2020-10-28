From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.google_auth: 1.20.1 -> 1.22.1
Date: Wed, 28 Oct 2020 21:43:48 +0000
Message-ID: <101029.c718226340@nixpkgs.nixlore.dev>
In-Reply-To: <101029@nixpkgs.nixlore.dev>
References: <101029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101029#issuecomment-718226340
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @jonringer @costrouc mind taking a look? Also now that 20.09 is released would I still backport this?
> 
> you may have to remove some "broken = true;", but yea. I'm fine with backporting non-major bumps. And if it doesn't cause regressions.

Not sure what you mean. I didn't explicitly add any `broken = true` at least. This is probably my own lack of knowledge.

> only one I'm concerned about backporting:
> 
> ```
> python3Packages.google_cloud_automl: 1.0.1 -> 2.0.0
> ```

Are you still evaluating or do you want me to look into if it's possible to keep this on 1.x?
