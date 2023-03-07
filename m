From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders.writeShellApplication: use unwrapped shellcheck
Date: Tue, 07 Mar 2023 20:06:26 +0000
Message-ID: <220030.c1458783287@nixpkgs.nixlore.dev>
In-Reply-To: <220030@nixpkgs.nixlore.dev>
References: <220030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220030#issuecomment-1458783287
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, sorry to cause the build time regression for you. I checked the git log briefly but must have missed your commit then. Also I wasn't affected because shellcheck.bin could be fetched from a cache when I tested the change.
