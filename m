From: "wakira" <wakira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/amdgpu: add option for Display Core support
Date: Sun, 03 Jan 2021 02:08:01 +0000
Message-ID: <107400.c753556626@nixpkgs.nixlore.dev>
In-Reply-To: <107400@nixpkgs.nixlore.dev>
References: <107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107400#issuecomment-753556626
X-GitHub-Login: wakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wakira
> Not to hijack this PR, but do you know whether DCN has anything to do with display stream compression (DSC) support?
> DSC doesn't seem to work with my RX5700XT (works on Windows though).

For 5700XT display core is enabled by default. I'm afraid DC might not be the problem here but you can try adding `amdgpu.dc=0` to boot.kernelParams to disable it. Have you tried another distro such as Archlinux?
