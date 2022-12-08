From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_production: 515.86.01 -> 525.60.11
Date: Thu, 08 Dec 2022 19:40:19 +0000
Message-ID: <203522.c1343263146@nixpkgs.nixlore.dev>
In-Reply-To: <203522@nixpkgs.nixlore.dev>
References: <203522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203522#issuecomment-1343263146
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#204174 would need to be merged first. 

In addition this driver is CUDA version `12.0` and I'm not sure whether that includes breaking changes. (like the broken EGL-cuda interop causing the issue mentioned above)
