From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: can't change cache and log directories
Date: Wed, 26 Aug 2020 19:31:56 +0000
Message-ID: <96191.c681080342@nixpkgs.nixlore.dev>
In-Reply-To: <96191@nixpkgs.nixlore.dev>
References: <96191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96191#issuecomment-681080342
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin The ticket mentioned that it is possible to recompile nginx with `--error-log-path=stderr`, which logs everything to stderr by default. Is this not something we want anyway because we log everything to journald in our services?
