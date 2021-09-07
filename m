From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adopt a new format for pkgs/misc/vim-plugins/vim-plugin-names and maintainers/scripts/luarocks-packages.csv
Date: Tue, 07 Sep 2021 20:35:04 +0000
Message-ID: <136248.c914612790@nixpkgs.nixlore.dev>
In-Reply-To: <136248@nixpkgs.nixlore.dev>
References: <136248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136248#issuecomment-914612790
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something like `<owner>/<repo> [from <provider>] [as <name>] [requires <dependencies>]` could be easy to migrate to

- `nvim-telescope/telescope.nvim requires plenary-nvim,popup-nvim`
- `my-gitlab-username/my-plugin.nvim from gitlab as the-actual-name requires plenary-nvim`
