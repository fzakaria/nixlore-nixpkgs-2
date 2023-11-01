From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 01 Nov 2023 12:31:15 +0000
Message-ID: <231951.rc1378739821@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1378522306@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1378522306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1378739821
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/uefi/lanzaboote-stub/default.nix b/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = with lib; {
> +    description = "Lanzaboote UEFI stub for SecureBoot enablement on NixOS systems";
> +    homepage = "https://github.com/nix-community/lanzaboote";
> +    license = licenses.gpl3Only;
> +    mainProgram = "lanzaboote_stub.efi";
> +    platforms = [ "x86_64-uefi" "i686-uefi" "aarch64-uefi" ];
> +    # i686: Builtins errors
> +    # aarch64: compile fine but...

shouldn't it be `    # aarch64: compiles fine but unable to test on real hardware`?
