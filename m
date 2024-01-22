From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Mon, 22 Jan 2024 05:28:47 +0000
Message-ID: <184362.c1903285672@nixpkgs.nixlore.dev>
In-Reply-To: <184362@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#issuecomment-1903285672
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'll require an `.env` file and a couple of locations to be symlinked due to the way firefly-iii/laravel works. Either that or they'll have to be patched in the source. The author is unwilling to let those locations be configurable. Another way would be to use overlayfs using the nix store location as the base for the service, which is perhaps the cleaner way.
