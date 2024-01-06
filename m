From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: console.font reset to default font at end of boot
Date: Sat, 06 Jan 2024 08:36:30 +0000
Message-ID: <219239.c1879595054@nixpkgs.nixlore.dev>
In-Reply-To: <219239@nixpkgs.nixlore.dev>
References: <219239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219239#issuecomment-1879595054
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I experienced the same issue on a Thinkpad T14s using the `amdgpu` driver.
Adding `boot.initrd.kernelModules = [ "amdgpu" ];` to my config fixed the issue for me.
