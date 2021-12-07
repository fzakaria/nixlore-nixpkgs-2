From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using magic-wormhole gives "ZIP does not support timestamps before 1980"
Date: Tue, 07 Dec 2021 14:47:40 +0000
Message-ID: <147840.c987994292@nixpkgs.nixlore.dev>
In-Reply-To: <147840@nixpkgs.nixlore.dev>
References: <147840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147840#issuecomment-987994292
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns great catch! My `~/.ssh` is not managed by NixOS/HM, which explains why I couldn't reproduce.

I would say this closes the issue on our end then. Thanks everyone!
