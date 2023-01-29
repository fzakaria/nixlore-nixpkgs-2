From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods: 0.4.7.0 -> 2022.12
Date: Sun, 29 Jan 2023 15:17:46 +0000
Message-ID: <198487.c1407691109@nixpkgs.nixlore.dev>
In-Reply-To: <198487@nixpkgs.nixlore.dev>
References: <198487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198487#issuecomment-1407691109
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repository browser confirmed working.

Resource errors culminate in:
```
Mesh: Loading LJ-GN-RockNS01.mesh.
FileNotFoundException: Cannot locate resource LJ-GN-RockNS01.mesh in resource group Greece-TerrnObjects. in ResourceGroupManager::openResource at /build/source/OgreMain/src/OgreResourceGroupManager.cpp (line 704)


FATAL ERROR: An internal error occured in Rigs of Rods.

Technical details below:

FileNotFoundException: Cannot locate resource LJ-GN-RockNS01.mesh in resource group Greece-TerrnObjects. in ResourceGroupManager::openResource at /build/source/OgreMain/src/OgreResourceGroupManager.cpp (line 704)

double free or corruption (!prev)
[1]    3958507 IOT instruction (core dumped)  ./result/bin/RoR
```
