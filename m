From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] postfix: fix "cant find <mysql.h>" when building with "withMySQL = true"
Date: Thu, 26 Nov 2020 14:26:45 +0000
Message-ID: <105034.c734327571@nixpkgs.nixlore.dev>
In-Reply-To: <105034@nixpkgs.nixlore.dev>
References: <105034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105034#issuecomment-734327571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an expert on overrides, personally I prefer applying the change on top of a local checkout that I reference during `nixos-rebuild`.

`ǹixos-rebuild -I nixpkgs=/path/to/nixpkgs/checkout switch`
