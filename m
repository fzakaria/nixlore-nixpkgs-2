From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupytext: fix build by adding `toml` dep
Date: Thu, 14 Jan 2021 08:09:32 +0000
Message-ID: <103148.c760006910@nixpkgs.nixlore.dev>
In-Reply-To: <103148@nixpkgs.nixlore.dev>
References: <103148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103148#issuecomment-760006910
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sort of backported this in 01c6a08a6f335d7d615556cfc9e720c5f00bc98e..0c8eea80051f9cb1aac9777a68ab895e8155fab8.

As only formerly broken packages were fixed or new packages were added, I figured this wouldn't have any negative impact on stabilty.
