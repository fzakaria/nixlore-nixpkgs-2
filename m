From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry2nix: regression due to change in nixpkgs Python packaging
Date: Wed, 02 Nov 2022 20:48:30 +0000
Message-ID: <198137.c1301220526@nixpkgs.nixlore.dev>
In-Reply-To: <198137@nixpkgs.nixlore.dev>
References: <198137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198137#issuecomment-1301220526
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To update here: It turns out the remaining issue that was complaining about `black` is a problem in nix-alien and not poetry2nix anymore. So that issue can probably be tracked at thiagokokada/nix-alien#45 now instead and this issue can probably be closed
