From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Tue, 22 Dec 2020 06:27:11 +0000
Message-ID: <107342.c749368554@nixpkgs.nixlore.dev>
In-Reply-To: <107342@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#issuecomment-749368554
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is good (and necessary!) work, thank you.

There is a lot of duplication to set up the the auth socket - can't we handle this as part of the activation script's environment instead so we only need to do it once?
