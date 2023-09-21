From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Thu, 21 Sep 2023 09:28:57 +0000
Message-ID: <195512.c1729203024@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-1729203024
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw I have a patcher for discord-canary in my flake, it should also update itself depending on discord-canary version in nixpkgs

`nix run github:surfaceflinger/flake#krisp-patch`

https://github.com/surfaceflinger/flake/blob/master/packages/krisp-patch/default.nix
