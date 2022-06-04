From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk7: 7.16.1 -> 7.17.4
Date: Sat, 04 Jun 2022 01:01:08 +0000
Message-ID: <175859.c1146484153@nixpkgs.nixlore.dev>
In-Reply-To: <175859@nixpkgs.nixlore.dev>
References: <175859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175859#issuecomment-1146484153
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a collection of plugins for elasticsearch in `pkgs/servers/search/elasticsearch/plugins.nix`, which refer to the exact version of elasticsearch. These should also be updated when updating elasticsearch itself https://github.com/NixOS/nixpkgs/blob/403db8d41c795d5db1bdb7ffe709897114a4907e/pkgs/servers/search/elasticsearch/plugins.nix#L41
