From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: r8125 ethernet driver
Date: Sat, 03 Dec 2022 15:13:59 +0000
Message-ID: <122029.c1336180197@nixpkgs.nixlore.dev>
In-Reply-To: <122029@nixpkgs.nixlore.dev>
References: <122029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122029#issuecomment-1336180197
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be solved/fixed here: https://github.com/NixOS/nixpkgs/blob/79ea4b7e4911d95bd4ac3a88b5dc47c945dc3086/pkgs/os-specific/linux/r8125/default.nix

However I'm not sure how to include it in my nixos config. According to `lsmod | grep r8125` returning nothing makes me believe it's not there by default?
