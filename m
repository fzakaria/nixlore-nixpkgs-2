From: "sandhose" <sandhose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (n)vim plugins building does not work on unstable
Date: Mon, 15 Nov 2021 17:34:59 +0000
Message-ID: <145980.c969147238@nixpkgs.nixlore.dev>
In-Reply-To: <145980@nixpkgs.nixlore.dev>
References: <145980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145980#issuecomment-969147238
X-GitHub-Login: sandhose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sandhose I can reproduce it, but looks like an error with you config, you are installing 2 times the same plugin, `rust-tools-nvim`
> here:
> https://github.com/sandhose/nixconf/blob/c684f4c536a656ac4bf5ceb9508159f4b50b093b/profiles/home-manager/vim/default.nix#L120
> and here:
> https://github.com/sandhose/nixconf/blob/c684f4c536a656ac4bf5ceb9508159f4b50b093b/profiles/home-manager/vim/default.nix#L133

That was it 🤦 
I was able to update nixpkgs, thanks!
