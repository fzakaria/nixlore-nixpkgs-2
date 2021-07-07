From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: issues with neovim 0.5.0 on an M1 macbook
Date: Wed, 07 Jul 2021 14:41:13 +0000
Message-ID: <129099.c875662966@nixpkgs.nixlore.dev>
In-Reply-To: <129099@nixpkgs.nixlore.dev>
References: <129099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129099#issuecomment-875662966
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, tonight came later than I expected - I encountered the same issue on M1 and filed https://github.com/NixOS/nixpkgs/pull/129543, which fixes it.
Seems that luajit version is not the issue here (https://github.com/NixOS/nixpkgs/pull/129542 did not work), as was suggested in https://github.com/neovim/neovim/issues/7879
Guess we should do a bit more digging
