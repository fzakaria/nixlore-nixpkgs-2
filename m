From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtual-ans: init at 3.0.2c
Date: Tue, 16 Jun 2020 19:15:27 +0000
Message-ID: <90624.rc441084467@nixpkgs.nixlore.dev>
In-Reply-To: <90624.patch.76dc375bb44e@nixpkgs.nixlore.dev>
References: <90624@nixpkgs.nixlore.dev> <90624.patch.76dc375bb44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90624#discussion_r441084467
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/virtual-ans/default.nix b/pkgs/applications/audio/virtual-ans/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    #else        if stdenv.isDarwin then "START_MACOS.app" # disabled because I cannot test on Darwin
> +    else abort "Unsupported platform: ${stdenv.platform.kernelArch}.";
> +
> +  meta = with stdenv.lib; {
> +    description = "Photoelectronic microtonal/spectral musical instrument";
> +    homepage = "https://warmplace.ru/soft/ans/";
> +    license = licenses.free;
> +

There shouldn't be a newline here, i think
