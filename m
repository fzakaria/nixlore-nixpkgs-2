From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `home-manager` NixOS module's `sharedModules` stopped supplying `pkgs` argument
Date: Tue, 12 Oct 2021 11:52:35 +0000
Message-ID: <140879.c940940742@nixpkgs.nixlore.dev>
In-Reply-To: <140879@nixpkgs.nixlore.dev>
References: <140879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140879#issuecomment-940940742
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a PR here: https://github.com/nix-community/home-manager/pull/2396

I wasn't able to use `hmModule` since it causes infinite recursion (hmModule use sharedModules).
