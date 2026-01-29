From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: console.font reset to default font at end of boot
Date: Thu, 29 Jan 2026 12:59:26 +0000
Message-ID: <219239.c3817539651@nixpkgs.nixlore.dev>
In-Reply-To: <219239@nixpkgs.nixlore.dev>
References: <219239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219239#issuecomment-3817539651
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with a system using a Nvidia GPU (2080 Ti). 
Adding/setting`boot.initrd.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];` fixed it
