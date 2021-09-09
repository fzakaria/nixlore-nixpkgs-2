From: "remgodow" <remgodow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-mail: 4.12.2 -> 4.12.7
Date: Thu, 09 Sep 2021 12:01:22 +0000
Message-ID: <136403.c916023954@nixpkgs.nixlore.dev>
In-Reply-To: <136403@nixpkgs.nixlore.dev>
References: <136403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136403#issuecomment-916023954
X-GitHub-Login: remgodow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played arount with the app, and no matter whether I use bundled electron or the one from nix-pkgs, there is more broken functionality:
- Open settings folder does not work
- Clicking links in emails does nothing
- Adding attachments does not work

I've built the project outside of nixpkgs, using nix-shell with required dependencies, and everything works. 

I wonder whether doing normal build using yarn (without yarn2nix etc) would be acceptable? There is a lot of build logic in .ts so it would be a lot of work to rewrite. Besides the build scripts are designed so that even with yarn the project is reproductible.
