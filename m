From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adopt a new format for pkgs/misc/vim-plugins/vim-plugin-names and maintainers/scripts/luarocks-packages.csv
Date: Tue, 07 Sep 2021 20:39:41 +0000
Message-ID: <136248.c914615177@nixpkgs.nixlore.dev>
In-Reply-To: <136248@nixpkgs.nixlore.dev>
References: <136248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136248#issuecomment-914615177
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and I don't think vim and luarocks need to use the same format. for vim plugins `luaversion` is not needed and `maintainers` can be set in `ovverides.nix`
