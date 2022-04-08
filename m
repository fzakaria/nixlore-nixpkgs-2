From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radarr fails to handle Gzip encoded requests
Date: Fri, 08 Apr 2022 00:23:24 +0000
Message-ID: <167506.c1092323218@nixpkgs.nixlore.dev>
In-Reply-To: <167506@nixpkgs.nixlore.dev>
References: <167506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167506#issuecomment-1092323218
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~ok some progress I think. The following two seem to work correctly in nixos 21.11 (and probably unstable as well)~~

Nevermind.  prowlarr and radarr both seem to work except when executed by the nixos module for some reason

If I try these, I get some certificate errors but it at least serves the webpages.
```
nix-shell --pure -p prowlarr --run Prowlarr
nix-shell --pure -p radarr --run Radarr
```
