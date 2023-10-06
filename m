From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lapce plugins
Date: Fri, 06 Oct 2023 12:42:44 +0000
Message-ID: <259250.c1750601500@nixpkgs.nixlore.dev>
In-Reply-To: <259250@nixpkgs.nixlore.dev>
References: <259250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259250#issuecomment-1750601500
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC Lapce plugins are WASM which means we don't necessairly need to build them (though it could be nice to have them packaged or a mechanism to easily do so), but I'd probably be better to leave packaging the editor along with plugins to something like [home-manager](https://github.com/nix-community/home-manager) as the plugins aren't bundled with the editor directly.
