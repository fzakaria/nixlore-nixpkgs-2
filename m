From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Fri, 12 Mar 2021 22:49:04 +0000
Message-ID: <108414.c797799465@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-797799465
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me like the `gnomeXYExtensions` attributes are not properly evaluated:

- The tooling (nix search etc.) does not show the packages, though it should
- The CI ran through although all extensions are broken since a few commits. Meaning that no packages were built.

Did I miss something in `all-packages.nix` or along the way, that I should have done?
