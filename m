From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg-agent user services do not work anymore, making it unusable as a ssh-agent
Date: Thu, 02 Feb 2023 17:36:45 +0000
Message-ID: <213794.c1414120265@nixpkgs.nixlore.dev>
In-Reply-To: <213794@nixpkgs.nixlore.dev>
References: <213794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213794#issuecomment-1414120265
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS itself having to write config files into the users home directory does not seem right.

It's rare but non unheard of, for example the syncthing module does exactly this.

> We usually don't do this and I think we still have better options here.

What are you thinking?

Anyway, I wrote a pretty comprehensive [test](https://github.com/NixOS/nixpkgs/compare/master...rnhmjoj:nixpkgs:pr-gnupg#diff-6457fa644e27cd3c4d79296279ff078b5f63934438c2026dd72bf1d28f1bc431) for gnupg and openssh. You should find it useful for experimenting.
