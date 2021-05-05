From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 SD card image broken on master
Date: Wed, 05 May 2021 17:50:10 +0000
Message-ID: <111683.c832888003@nixpkgs.nixlore.dev>
In-Reply-To: <111683@nixpkgs.nixlore.dev>
References: <111683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111683#issuecomment-832888003
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick idea but what about adding a `optionalKernelModules` or something like that and then use `availableKernelModules` \setminus `optionalKernelModules` as the required kernel modules?

Edit: or yeah depending on how it would work using a dictionary?
