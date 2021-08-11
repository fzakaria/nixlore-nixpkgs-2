From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Luarocks pyupdater followup
Date: Wed, 11 Aug 2021 23:20:38 +0000
Message-ID: <133296.c897224633@nixpkgs.nixlore.dev>
In-Reply-To: <133296@nixpkgs.nixlore.dev>
References: <133296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133296#issuecomment-897224633
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked all updaters keep working. The lua updater is much much faster with python multiprocessing (the old bash script relied on parallel but it never worked for me). The luarocks update doesn't rewrite_input as vim does but I hope it can some day.
