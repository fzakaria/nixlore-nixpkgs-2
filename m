From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immersed-vr: init at 9.6
Date: Thu, 12 Oct 2023 04:11:05 +0000
Message-ID: <260362.c1758881712@nixpkgs.nixlore.dev>
In-Reply-To: <260362@nixpkgs.nixlore.dev>
References: <260362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260362#issuecomment-1758881712
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked for other derivations that used appimageTools.wrapType2, and I found that we can change the name using extraInstallCommands.

cf.
https://github.com/NixOS/nixpkgs/blob/f99e5f03cc0aa231ab5950a15ed02afec45ed51a/pkgs/applications/networking/station/default.nix#L25-L26
