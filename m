From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg: black screen on boot with sddm (with xorg 1.20.11)
Date: Sun, 18 Apr 2021 21:13:35 +0000
Message-ID: <119822.c822062669@nixpkgs.nixlore.dev>
In-Reply-To: <119822@nixpkgs.nixlore.dev>
References: <119822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119822#issuecomment-822062669
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test `d7f66d47c7d7674ebb64fbfe11f79a406524d4ff` and `d7f66d47c7d7674ebb64fbfe11f79a406524d4ff~`.

What is `hardware.opengl.setLdLibraryPath = true` for?
https://github.com/mjlbach/nix-dotfiles/blob/16cdd3510fb6e5e8a55bda4df1839de51a8e7cc2/nixos/configuration.nix#L130

Supposedly `hardware.nvidia.modesetting.enable = true` is not supported by Nvidia.
https://github.com/mjlbach/nix-dotfiles/blob/16cdd3510fb6e5e8a55bda4df1839de51a8e7cc2/nixos/configuration.nix#L122
