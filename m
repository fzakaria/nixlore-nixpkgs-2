From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: unable to login into epic game store
Date: Sun, 20 Mar 2022 18:26:52 +0000
Message-ID: <164997.c1073306537@nixpkgs.nixlore.dev>
In-Reply-To: <164997@nixpkgs.nixlore.dev>
References: <164997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164997#issuecomment-1073306537
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until PR merged, replace `bottles` in your configuration.nix with 
``` nix
(bottles.override {bottlesExtraLibraries = pkgs: with pkgs; [ gnutls ];})
```
