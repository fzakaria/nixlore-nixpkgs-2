From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim missing libstdc++.so.6
Date: Fri, 03 Sep 2021 10:36:17 +0000
Message-ID: <130152.c912439618@nixpkgs.nixlore.dev>
In-Reply-To: <130152@nixpkgs.nixlore.dev>
References: <130152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130152#issuecomment-912439618
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, I only tried removing some of the directories from `~/.local/share/nvim`, which didn't work. But now when I did like @lobre suggested and deleted (or moved, in my case) the entire folder, everything seems to work like it should after reinstalling packer.nvim and all the plugins and language servers again.
