From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adopt a new format for pkgs/misc/vim-plugins/vim-plugin-names and maintainers/scripts/luarocks-packages.csv
Date: Tue, 29 Mar 2022 00:20:42 +0000
Message-ID: <136248.c1081275696@nixpkgs.nixlore.dev>
In-Reply-To: <136248@nixpkgs.nixlore.dev>
References: <136248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136248#issuecomment-1081275696
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hit https://github.com/NixOS/nixpkgs/issues/166007 and would like to change the format. I would vote for a csv file:
`repo_uri,branch,specific_rev,maintainers`.
Problem with csv is that adding a column is a pain. I dont like json because no comment/repetitive.
What about toml ? It forces us to fetch a toml dependency (I hear newer python will have a toml library included in the batteries) but is the best of both worlds, and is used by poetry too.

Would also help me prototype https://github.com/NixOS/nixpkgs/pull/160484 that kinda works but I am looking for ways to integrate it more cleanly in the nixpks ecosystem.
