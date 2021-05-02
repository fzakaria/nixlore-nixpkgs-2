From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim, neovimUtils, neovim-qt: drop python2 support
Date: Sun, 02 May 2021 17:36:42 +0000
Message-ID: <121339.c830843968@nixpkgs.nixlore.dev>
In-Reply-To: <121339@nixpkgs.nixlore.dev>
References: <121339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121339#issuecomment-830843968
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only pynvim occurrence that are left are scoped with `python3.pkgs` or `python3Packages`, so I guess you are not using the matching utils or wrapper from this branch.

Squashing now.
