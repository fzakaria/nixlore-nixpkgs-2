From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.rider : added udev to extraLdPath
Date: Tue, 15 Aug 2023 06:52:12 +0000
Message-ID: <249107.c1678499171@nixpkgs.nixlore.dev>
In-Reply-To: <249107@nixpkgs.nixlore.dev>
References: <249107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249107#issuecomment-1678499171
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For future reference, this is required by the function Help -> Collect Logs.

good to know and too bad it wouldn't solve the actual issue I'm experiencing 

> I'm having these errors in GoLand as well. Probably worth adding to other products too

Is it safe to assume it is required by all IDEA based products and must be included at the `mkJetBrainsProduct`?
