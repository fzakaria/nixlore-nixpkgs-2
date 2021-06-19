From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.udev.extraHwdb rules that worked on NixOS 20.09 no longer work on 21.05
Date: Sat, 19 Jun 2021 07:42:06 +0000
Message-ID: <127443.c864370845@nixpkgs.nixlore.dev>
In-Reply-To: <127443@nixpkgs.nixlore.dev>
References: <127443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127443#issuecomment-864370845
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I don't know much about hwdb. If you just need to swap a few keys, a possible workaround is to use xkb. You can design a layout based on your current one but with keys swapped and install it via `services.xserver.extraLayouts`. If you also add `console.useXkbConfig` you have remapped the keys in virtually all applications.

There is an example in the manual if you want to try: https://nixos.org/manual/nixos/stable/#custom-xkb-layouts.
