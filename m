From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: don't enable modules for excludePackages
Date: Wed, 23 Sep 2020 01:37:08 +0000
Message-ID: <98510.c697070351@nixpkgs.nixlore.dev>
In-Reply-To: <98510@nixpkgs.nixlore.dev>
References: <98510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98510#issuecomment-697070351
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are confusing options since for these specific programs using `environment.gnome3.excludePackages` doesn't do anything, and if this solution is accepted, then there are two separate ways to configure the same thing. Perhaps a better way would be in each relevant program module (ex. nixos/modules/services/desktops/gnome3/sushi.nix) to have an assertion that the package is not in `excludePackages`?
