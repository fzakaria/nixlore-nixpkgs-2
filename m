From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: Vulkan doesn't work if amdvlk is installed
Date: Mon, 04 Jul 2022 14:27:00 +0000
Message-ID: <179918.c1173883398@nixpkgs.nixlore.dev>
In-Reply-To: <179918@nixpkgs.nixlore.dev>
References: <179918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179918#issuecomment-1173883398
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And without `amdvlk`, Vulkan works even after that commit.
Seems to be caused by https://github.com/GPUOpen-Drivers/AMDVLK/issues/278.
