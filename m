From: "pghvlaans" <pghvlaans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva-minimal-1.8.3: build failure
Date: Sat, 11 Jun 2022 13:22:52 +0000
Message-ID: <176673.c1152927531@nixpkgs.nixlore.dev>
In-Reply-To: <176673@nixpkgs.nixlore.dev>
References: <176673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176673#issuecomment-1152927531
X-GitHub-Login: pghvlaans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's empty! Maybe that's the issue.

````
[pghvlaans@ambiorix] ~ $ nix show-config | grep sandbox-paths
sandbox-paths = 
````
