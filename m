From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Thu, 10 Jun 2021 06:45:01 +0000
Message-ID: <108598.c858357949@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-858357949
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @nh2 If you don't mind, could you post the contents of `/usr/share/vulkan/icd.d/nvidia_icd.json` and `/usr/share/vulkan/icd.d/nvidia_icd32.json` inside the non-working steam fhs-env?
> 
> How do I resolve the `/usr/share/vulkan` to a nix store path (or whatever other path on my system)? I'm not familiar with fhs-envs.

I know of the following possibilities: Either by using the "Browse local files" (or similar, don't know about the exact English naming) option in a game's settings menu in steam, which should give you a file manager inside the fhs-env, or by looking up the store path of the fhs-env by inspecting the contents of the `steam` wrapper script that is installed by NixOS.  If it is installed system-wide, you could also grep like this: `nix-store -qR /run/current-system | steam`.
