From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Wed, 01 Dec 2021 21:30:30 +0000
Message-ID: <148197.c984071691@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-984071691
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> new folder is added at the root of the package, and we don't list it as one of the outputs?

I think the best answer is we fail. If we make the rule more complicated than "every directory gets its own output" then the rule is subject to change and break users by surprise and in ugly ways.
