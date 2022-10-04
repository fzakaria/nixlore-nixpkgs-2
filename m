From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add puae retroarch core
Date: Tue, 04 Oct 2022 15:52:40 +0000
Message-ID: <194247.rc987065023@nixpkgs.nixlore.dev>
In-Reply-To: <194247.patch.fbbf9ff6df94@nixpkgs.nixlore.dev>
References: <194247@nixpkgs.nixlore.dev> <194247.patch.fbbf9ff6df94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194247#discussion_r987065023
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
> @@ -727,6 +728,18 @@ in
> [...]
>  
> +  puae = mkLibRetroCore {
> +    core = "puae";
> +    description = "Amiga emulator based on WinUAE";
> +    license = lib.licenses.gpl2Only;
> +    makefile = "Makefile";
> +    patches = fetchpatch {
> +        url = "https://github.com/repojohnray/libretro-uae/commit/90ba4c9bb940e566781c3590553270ad69cf212e.patch";

```suggestion
        url = "https://github.com/libretro/libretro-uae/commit/90ba4c9bb940e566781c3590553270ad69cf212e.patch";
```
