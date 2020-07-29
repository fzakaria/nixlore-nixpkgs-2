From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-color-emoji: init at unstable-2020-04-13
Date: Wed, 29 Jul 2020 23:17:29 +0000
Message-ID: <94125.c665978542@nixpkgs.nixlore.dev>
In-Reply-To: <94125@nixpkgs.nixlore.dev>
References: <94125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94125#issuecomment-665978542
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all suggestions. I rewrited to pull from repo and build. I used a specific commit(from 2020-04-13) because latest couldn't build successful. Also, I quoted urls and moved the line in all-packages.nix to ### DATA sorted alphabetically.
And when I was looking other packages I found that can select multiple licenses so I added asl20.
Tested running nix-build, nixpkgs-review, installed system-wide in configuration.nix.
