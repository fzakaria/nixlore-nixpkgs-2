From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartdns: rewrite and simplify the systemd service
Date: Wed, 18 Aug 2021 16:24:55 +0000
Message-ID: <134305.c901253014@nixpkgs.nixlore.dev>
In-Reply-To: <134305@nixpkgs.nixlore.dev>
References: <134305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134305#issuecomment-901253014
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is they are trying to be compatible with older init systems

The `systemd` unit stands on its own, of course, so you might consider asking the question upstream. It seems like a good change that other distros that use `systemd` could benefit from.
