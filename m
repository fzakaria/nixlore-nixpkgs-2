From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Thu, 06 Aug 2020 09:44:13 +0000
Message-ID: <91084.c669828296@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-669828296
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another regression is that extraCommands no longer lets you create writable directories inside the image.

That is interesting. As far as I can see `extraCommands` does not change the permissions, and pretty much just copies a store path inside the container as-is. @thatsmydoing, do you have an example I can use to reproduce your issue?
