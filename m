From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.19 -> 2.3.4
Date: Mon, 01 May 2023 08:24:51 +0000
Message-ID: <225136.c1529479498@nixpkgs.nixlore.dev>
In-Reply-To: <225136@nixpkgs.nixlore.dev>
References: <225136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225136#issuecomment-1529479498
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be removed:

https://github.com/NixOS/nixpkgs/blob/0ee153be7722e34bffe845953a0b72ce41bdb72f/pkgs/development/ruby-modules/gem-config/default.nix#L349-L351

Also, `darwin.autoSignDarwinBinariesHook` needs to be added there. This fixes `vagrant` on my aarch64-darwin machine.
