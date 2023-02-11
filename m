From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirt: Unable to find a satisfying virtiofsd
Date: Sat, 11 Feb 2023 06:52:30 +0000
Message-ID: <187078.c1426638284@nixpkgs.nixlore.dev>
In-Reply-To: <187078@nixpkgs.nixlore.dev>
References: <187078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187078#issuecomment-1426638284
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor clarification: the tag needs a self-closing `/` so it's `<binary path='/run/current-system/sw/bin/virtiofsd' xattr='on'/>`, and it goes in the filesystem section.
