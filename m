From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: Add vim-addon-nix to show broken build
Date: Wed, 12 Jan 2022 09:32:13 +0000
Message-ID: <154560.c1010834971@nixpkgs.nixlore.dev>
In-Reply-To: <154560@nixpkgs.nixlore.dev>
References: <154560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154560#issuecomment-1010834971
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to sum up just swap the pathogen implementation with the native one. I will submit a PR to remove pathogen and see if people react (or at least add a warning to switch to native packagement). plug and vundle have extra features compared to vim packages taht I dont think pathogen has. If true, it makes no sense to keep it.
