From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vimplugin update to fix coc
Date: Sun, 29 May 2022 18:34:22 +0000
Message-ID: <175324.c1140502346@nixpkgs.nixlore.dev>
In-Reply-To: <175324@nixpkgs.nixlore.dev>
References: <175324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175324#issuecomment-1140502346
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As to the coc-nvim problem with home manager, I just confirmed that building my nixos configuration against this PR works, while building it against nixpkg's master fails on home-manager's neovim with `E117: Unknown function: coc#float#create_notification`. So this indeed fixes my particular problem.
