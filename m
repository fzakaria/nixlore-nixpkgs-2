From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lighttpd is missing the directory listing mod
Date: Sun, 24 Jul 2022 14:07:17 +0000
Message-ID: <182663.c1193325696@nixpkgs.nixlore.dev>
In-Reply-To: <182663@nixpkgs.nixlore.dev>
References: <182663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182663#issuecomment-1193325696
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>However, I wonder if the eval time asserting of known modules is worth it. Should we just drop it?

lighttpd modules must be loaded in a given order, so I think it makes sense for NixOS to handle that ordering.
