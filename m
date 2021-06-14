From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: add postSessionCommands
Date: Mon, 14 Jun 2021 05:55:10 +0000
Message-ID: <126313.c860388788@nixpkgs.nixlore.dev>
In-Reply-To: <126313@nixpkgs.nixlore.dev>
References: <126313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126313#issuecomment-860388788
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one ramification of remove the exec's is that bash will be the one to intercept signals. And this may not be desirable, as I've had orphaned processes in the past because this type of behavior
