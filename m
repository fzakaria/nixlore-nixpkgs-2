From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartdns: Fix systemd service
Date: Sat, 18 Sep 2021 04:49:35 +0000
Message-ID: <138363.c922183867@nixpkgs.nixlore.dev>
In-Reply-To: <138363@nixpkgs.nixlore.dev>
References: <138363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138363#issuecomment-922183867
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we add an `if` clause to make sure that this `postPatch` only takes effect when it is at version 35?

I think `rm -f` is a cleaner and harmless method if you want to disable the error message when "systemd/smartdns.service" does not exist.
