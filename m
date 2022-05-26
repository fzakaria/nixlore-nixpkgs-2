From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc/os-release` is incompatible with the R interpreter
Date: Thu, 26 May 2022 00:01:37 +0000
Message-ID: <174633.c1137995044@nixpkgs.nixlore.dev>
In-Reply-To: <174633@nixpkgs.nixlore.dev>
References: <174633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174633#issuecomment-1137995044
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -    );
> +    ) + “\n”;

This! It shouldn’t be needed and yet here we are. No harm in doing so that though, so I’m all for this.

> Let me know what you think, and I’d be happy to open a PR wherever we decide the fix should be made.

Sounds great!
