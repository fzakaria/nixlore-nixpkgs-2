From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK30, wxmac: drop
Date: Fri, 14 Jul 2023 21:54:05 +0000
Message-ID: <222526.c1636482176@nixpkgs.nixlore.dev>
In-Reply-To: <222526@nixpkgs.nixlore.dev>
References: <222526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222526#issuecomment-1636482176
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope. `wxGTK` is actually a misnomer in nixpkgs - `wxGTK32` does not use GTK on darwin.

https://github.com/NixOS/nixpkgs/blob/afd92f23e3bcee2504a2fce54d81f80a4d18a2f0/pkgs/development/libraries/wxwidgets/wxGTK32.nix#L72-L73
