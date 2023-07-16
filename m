From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temporal-cli: fix missing meta.platforms preventing Hydra builds
Date: Sun, 16 Jul 2023 11:38:05 +0000
Message-ID: <243518.c1637060704@nixpkgs.nixlore.dev>
In-Reply-To: <243518@nixpkgs.nixlore.dev>
References: <243518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243518#issuecomment-1637060704
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still has `10.rebuild-darwin: 0`, which means that there will be no new build on Hydra.
