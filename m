From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.gateway: init at 213.5744.213
Date: Sat, 25 Jun 2022 22:02:36 +0000
Message-ID: <148035.c1166368619@nixpkgs.nixlore.dev>
In-Reply-To: <148035@nixpkgs.nixlore.dev>
References: <148035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148035#issuecomment-1166368619
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made some progress towards a more up-to-date changeset in https://github.com/anoadragon453/nixpkgs/commits/anoa/jetbrains-gateway-222.3153.1, which people can make use of.

The second most recent commit (e42f77fc519875c4605bd106ed859d1835e54df4) inits JetBrains Gateway at 222.3153.1. However, I found that this version required a version of [JetBrains Runtime](https://github.com/JetBrains/JetBrainsRuntime/releases) of at least v17.*. Nixpkgs looks to [only have v11.*](https://github.com/NixOS/nixpkgs/blob/ccf8bdf72624521358be6bb7d9b524c4cbcf7aff/pkgs/development/compilers/jetbrains-jdk/default.nix#L1) at the moment.

So the most recent commit (4c6c136e01a14d85f16f505cb4e0f5c5df383357) instead inits JetBrains Gateway 213.6777.25, which works with JetBrains Runtime v11.*. This compiles and installs successfully, though I couldn't get it working with a running instance of gitpod. I was unable to determine if this was an issue with my credentials or the software installation though.
