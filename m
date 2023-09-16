From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita fails to open, errors with Segmentation fault
Date: Sat, 16 Sep 2023 03:51:46 +0000
Message-ID: <255372.c1722124516@nixpkgs.nixlore.dev>
In-Reply-To: <255372@nixpkgs.nixlore.dev>
References: <255372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255372#issuecomment-1722124516
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running it with your nixpkgs version (with `nix run github:NixOS/nixpkgs/ace5093e36ab1e95cb9463863491bee90d5a4183#krita`) and it works for me.

> Additionally, I noticed I can only get the program to actually run when I run it with sudo krita

Maybe that's an indication of something is wrong with your normal user's environment. You say "Krita suddenly won't open anymore", can you verify if you can launch krita built from older nixpkgs version or not?
