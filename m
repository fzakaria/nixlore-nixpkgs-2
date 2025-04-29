From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JetBrains Fleet
Date: Tue, 29 Apr 2025 17:48:38 +0000
Message-ID: <242322.c2839721534@nixpkgs.nixlore.dev>
In-Reply-To: <242322@nixpkgs.nixlore.dev>
References: <242322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242322#issuecomment-2839721534
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some work on this to get it to work in my home-manager, however it definitely isn't the ideal way to create the package as it patch ELFs instead of using our packaged JetBrains JDK, and I am not sure if it works perfectly

https://github.com/hexadecimalDinosaur/nur/blob/main/pkgs/jetbrains-fleet/default.nix
