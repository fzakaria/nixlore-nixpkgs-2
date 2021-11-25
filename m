From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] synology-drive-client: merge with "synology-drive"
Date: Thu, 25 Nov 2021 19:59:44 +0000
Message-ID: <147099.c979446427@nixpkgs.nixlore.dev>
In-Reply-To: <147099@nixpkgs.nixlore.dev>
References: <147099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147099#issuecomment-979446427
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i guess having both `synology-drive` and `synology-drive-client` could be misleading. user may think the one without `-client` is the server?

Yeah, I think `synology-drive-client` is a better name to easily recognize what the pkg does.

> You could also have an alias of the form `throw "synology-drive-client has been superseded by synology-drive"`. Then users that have `synology-drive-client` installed know how to fix their config when the upgrade happens

I think this is the best way to remove any confusion caused by merging the two pkgs.

I created a pull request to your fork @jcouyang adding said alias.
