From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.bufferize-vim: init
Date: Wed, 01 Dec 2021 16:59:26 +0000
Message-ID: <148130.r820541636@nixpkgs.nixlore.dev>
In-Reply-To: <148130@nixpkgs.nixlore.dev>
References: <148130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148130#pullrequestreview-820541636
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That is not how you actually add a vim plugin on nixpkgs.
You can add bufferize by running this command:
`GITHUB_API_TOKEN=my_token ./pkgs/misc/vim-plugins/update.py --add "AndrewRadev/bufferize.vim" --proc 2` at the root of nixpkgs.
You will want to create a GitHub API token with at least `public_repo` access to avoid rate limiting when running the script.
The script also commits the changes so make sure you are on a clean branch.
