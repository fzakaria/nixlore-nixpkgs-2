From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: remove invalid `--database-table-prefix` option
Date: Sat, 28 Aug 2021 12:38:05 +0000
Message-ID: <135946.r741022819@nixpkgs.nixlore.dev>
In-Reply-To: <135946@nixpkgs.nixlore.dev>
References: <135946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135946#pullrequestreview-741022819
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we remove the option and add `mkRemovedOption` (or whatever it is called, blanking atm)? Leaving an option that does nothing will probably be confusing and potentially misleading.
