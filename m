From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `linuxPackages_latest` fails to load `amdgpu` module on boot
Date: Wed, 31 Jan 2024 18:19:30 +0000
Message-ID: <177581.c1919669769@nixpkgs.nixlore.dev>
In-Reply-To: <177581@nixpkgs.nixlore.dev>
References: <177581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177581#issuecomment-1919669769
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have since updated my version of `nixos-22.05` to `72783a2d0dbbf030bff1537873dd5b85b3fb332f`. My version of `linuxPackages_latest.kernel` is now `5.19.9` and the problem seems to have been resolved!
> 
> Closing this issue as it's no longer a problem.

@jakehamilton thanks! I ran into the same issue and using `linuxPackages_latest.kernel` fixed it for me
