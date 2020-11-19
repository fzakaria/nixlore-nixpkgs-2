From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.4.0 -> 0.5.2
Date: Thu, 19 Nov 2020 18:00:34 +0000
Message-ID: <103472.c730542293@nixpkgs.nixlore.dev>
In-Reply-To: <103472@nixpkgs.nixlore.dev>
References: <103472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103472#issuecomment-730542293
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> $ aerc
> Failed to load config: Unable to load default styleset: Can't find styleset "default" in any of [@SHAREDIR@/stylesets/]
> ```
I suspect this is because the patch should also be affecting the stylesets config too. I'm having a look at that now, though I could probably do with some help from @tadeokondrak
