From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc, matrix-appservice-slack, mx-puppet-discord: set pname
Date: Sun, 23 May 2021 23:39:53 +0000
Message-ID: <124200.c846643972@nixpkgs.nixlore.dev>
In-Reply-To: <124200@nixpkgs.nixlore.dev>
References: <124200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124200#issuecomment-846643972
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest, I don't fully understand your motivation this, but I also can't imagine a way this may break things, so it's okay.

Immediate motivation is for #114419, it needs to be able to get the right binary and node module name for appservices.
I figure setting the right pname for packages is a positive thing either way.
