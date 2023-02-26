From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia hardware video decode/CUDA broke
Date: Sun, 26 Feb 2023 05:04:16 +0000
Message-ID: <216628.c1445269996@nixpkgs.nixlore.dev>
In-Reply-To: <216628@nixpkgs.nixlore.dev>
References: <216628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216628#issuecomment-1445269996
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the following overlay can be used while the linked PR doesn't arrive on master: https://github.com/GGG-KILLER/nixos-configs/blob/master/common/overlays/ffmpeg-cuda-fix.nix

Although some modifications might be needed as this was made for ffmpeg and jellyfin-ffmpeg.
