From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/kmscon: fix systemd configuration
Date: Wed, 17 Feb 2021 16:29:18 +0000
Message-ID: <113237.c780679678@nixpkgs.nixlore.dev>
In-Reply-To: <113237@nixpkgs.nixlore.dev>
References: <113237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113237#issuecomment-780679678
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will make `kmscon` run on every new tty right? Could we also add an option to the module so it only runs on certain ttys?

That is correct, but that is also the intent of the existing code (unless I misunderstand). I would suggest we expand that in a follow up PR since this one is just meant to fix the broken module.
