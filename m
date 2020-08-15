From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Sat, 15 Aug 2020 20:08:18 +0000
Message-ID: <95225.rc471029451@nixpkgs.nixlore.dev>
In-Reply-To: <95225.patch.5debc5776042@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev> <95225.patch.5debc5776042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#discussion_r471029451
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  preConfigure = ''
> +    mkdir -p "$out/share/vulkan/"
> +    ln -sf "${vulkan-headers}/share/vulkan/registry/" $out/share/vulkan/
> +    ln -sf "${vulkan-headers}/include" $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Vulkan and OpenGL overlay for monitoring FPS, temperatures, CPU/GPU load and more.";

Description should not have a period at the end: https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
