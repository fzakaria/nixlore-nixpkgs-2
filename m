From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow use of "mac" as a pinentry flavor
Date: Fri, 30 Jun 2023 23:34:50 +0000
Message-ID: <240819.c1615276409@nixpkgs.nixlore.dev>
In-Reply-To: <240819@nixpkgs.nixlore.dev>
References: <240819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240819#issuecomment-1615276409
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only now did I realize that [`services.gpg-agent` is not supported on macOS](https://github.com/nix-community/home-manager/blob/0f71012724b151aa02c8f05f2dc0e121e7a4371e/modules/services/gpg-agent.nix#L266-L268). It uses _systemd_, which won't work there. Issues nix-community/home-manager#91 and nix-community/home-manager#3864 are pertinent.
