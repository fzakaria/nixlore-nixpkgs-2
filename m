From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg{,_{4,5}}-headless: init
Date: Sun, 16 Oct 2022 13:37:23 +0000
Message-ID: <196263.c1279971857@nixpkgs.nixlore.dev>
In-Reply-To: <196263@nixpkgs.nixlore.dev>
References: <196263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196263#issuecomment-1279971857
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think of calling it `headless` instead?
> 

No problem at all. Done.

> Essentially what you're building is a ffmpeg which doesn't come with dependencies that are only useful on a headed system rather than one that doesn't come with any, are you?

Yep. My main motivation was to reduce the closure size to help my poor 30gb "server".
