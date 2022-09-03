From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Sat, 03 Sep 2022 14:09:16 +0000
Message-ID: <188187.c1236127556@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1236127556
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg AFAIU:
- Regarding the `IMGUI_*_BINDING` conditions, [it might be looking for these files here](https://github.com/ocornut/imgui/tree/master/backends) and. In the `imgui` [configuration](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/libraries/imgui/default.nix#L26), you would be able to find them at `$out/include/imgui/backends`.
- Regarding the `IMGUI_FREETYPE`, it might be looking for the ones at `$out/include/imgui/misc/freetype`.

Not sure what else to provide.
