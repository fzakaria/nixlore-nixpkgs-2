From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Mon, 31 Aug 2020 09:04:30 +0000
Message-ID: <95194.c683659767@nixpkgs.nixlore.dev>
In-Reply-To: <95194@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#issuecomment-683659767
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `hardware-configuration` not detected and anything that wants to use `<nixpkgs>` we'll have to conditionally change the syntax to like `inputs.nixpkgs.nixosModules.notDetected`. IIRC at a glance there's a lot of code that would have to be different.
