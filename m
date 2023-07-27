From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd: 2.4.2 -> 2.4.3
Date: Thu, 27 Jul 2023 07:23:54 +0000
Message-ID: <245327.c1653048224@nixpkgs.nixlore.dev>
In-Reply-To: <245327@nixpkgs.nixlore.dev>
References: <245327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245327#issuecomment-1653048224
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not mine, so does the new release affect it somehow?

Hmmm, if we change it at compile time it won't run from commandline anymore. Only in the service.
Since the keyd folder doesn't exit. I guess it's okay actually, since you'd not usually run it manually.
