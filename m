From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 2020-06-19 -> 2020-10-08
Date: Mon, 03 May 2021 17:23:34 +0000
Message-ID: <121522.c831408421@nixpkgs.nixlore.dev>
In-Reply-To: <121522@nixpkgs.nixlore.dev>
References: <121522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121522#issuecomment-831408421
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, turns out it still builds without all the old deps! I also tested the binary and it still works, so I'm not sure if removing all the other deps could cause something to go wrong at runtime, but it builds just fine.

I also added the `runHook`s recommended by the bot, and made the script a lil bit safer by quoting some paths and adding `set -euo pipefail` so the script aborts on errors, unknown variables and on errors in piped statements ([link](https://coderwall.com/p/fkfaqq/safer-bash-scripts-with-set-euxo-pipefail)).
