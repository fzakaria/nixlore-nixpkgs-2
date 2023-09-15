From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcuda.so: driver mismatch on nixos-rebuild switch
Date: Fri, 15 Sep 2023 17:19:02 +0000
Message-ID: <255070.c1721606099@nixpkgs.nixlore.dev>
In-Reply-To: <255070@nixpkgs.nixlore.dev>
References: <255070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255070#issuecomment-1721606099
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `libnvidia-vulkan*` ...  is loaded from boot

But do we need to load `libnvidia-vulkan*` from "boot"? Why don't we load it from `/run/current-system` instead, this seems to have worked so far, and there's only two libraries (cuda, nvml) I know by now we might want to load from `/run/booted-system`
