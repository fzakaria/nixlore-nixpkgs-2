From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.11.3 -> 1.11.4 -> 1.11.5
Date: Sun, 04 Jul 2021 13:34:48 +0000
Message-ID: <128945.c873592130@nixpkgs.nixlore.dev>
In-Reply-To: <128945@nixpkgs.nixlore.dev>
References: <128945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128945#issuecomment-873592130
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I had some time to finally look into this and it needs rust 1.53.0 but nixpkgs is on [1.52.1](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/rust/1_52.nix)

Update: 1.11.5 build fine with rust 1.53.0
