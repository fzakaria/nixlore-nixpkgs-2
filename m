From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtile
Date: Wed, 30 Aug 2023 10:49:33 +0000
Message-ID: <252320.c1698930711@nixpkgs.nixlore.dev>
In-Reply-To: <252320@nixpkgs.nixlore.dev>
References: <252320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252320#issuecomment-1698930711
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're trying to build Qtile from the git repo, which is not possible with some specific changes to your overlay. Please take a look at my (working) version for ideas: https://gist.github.com/arjan-s/bc942826ff1d2e5e60430740fef912fd#file-overlay_qtile_master-nix-L35
