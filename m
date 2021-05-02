From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim, neovimUtils, neovim-qt: drop python2 support
Date: Sun, 02 May 2021 20:41:26 +0000
Message-ID: <121339.c830868690@nixpkgs.nixlore.dev>
In-Reply-To: <121339@nixpkgs.nixlore.dev>
References: <121339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121339#issuecomment-830868690
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to get it working once I realized `home-manager` calls `wrapNeovimUnstable`, I then created an overlay for that package instead. Sorry for the noise, but I can confirm this works for me now.
