From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam does not run anymore
Date: Mon, 07 Sep 2020 22:50:29 +0000
Message-ID: <97234.c688532345@nixpkgs.nixlore.dev>
In-Reply-To: <97234@nixpkgs.nixlore.dev>
References: <97234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97234#issuecomment-688532345
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nix-build '<nixpkgs/nixos>' -A vm -I nixos-config=./configuration.nix` I was able to start Steam (or at least the updater, which then crashed because of too less storage space).  But I had to do some tweaks to the configuration to make it work, most notably swithing to xfce and lightdm from gnome and gdm and using modesetting instead of the nvidia driver. Otherwise, it wouldn't have started.
