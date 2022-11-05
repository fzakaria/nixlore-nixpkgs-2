From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pystray: Add appindicator support
Date: Sat, 05 Nov 2022 23:22:06 +0000
Message-ID: <199761.c1304663770@nixpkgs.nixlore.dev>
In-Reply-To: <199761@nixpkgs.nixlore.dev>
References: <199761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199761#issuecomment-1304663770
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting an error while running `nixpkgs-review` since `libayatana-appindicator-gtk3` is an [alias](https://github.com/NixOS/nixpkgs/blob/6a6b2482438c47c5af1bee65d1d86d854b480762/pkgs/top-level/aliases.nix#L725-L726) of `libayatana-appindicator` and `nixpkgs-review` runs with `allowAliases = false`:

Fixed and force pushed
