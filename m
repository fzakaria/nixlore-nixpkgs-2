From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Sat, 15 Jun 2024 22:52:30 +0000
Message-ID: <212328.c2170959827@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#issuecomment-2170959827
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of the 
```
ln -s /nix $out/nix
```
It hardcodes "/nix/", which i'd like to avoid (perhaps with builtins.storeDir?) and perhaps ensure it is "/nix/store" instead.

I'm merging as-is to make progress, but please come back to this.
