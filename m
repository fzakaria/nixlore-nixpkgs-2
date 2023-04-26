From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: set nixpkgs=${pkgs.path} when in pure eval mode
Date: Wed, 26 Apr 2023 15:53:00 +0000
Message-ID: <227910.c1523656264@nixpkgs.nixlore.dev>
In-Reply-To: <227910@nixpkgs.nixlore.dev>
References: <227910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227910#issuecomment-1523656264
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about just detecting if flakes are enabled in the `nix.settings` or whatever
