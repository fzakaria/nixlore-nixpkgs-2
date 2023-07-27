From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: add support for 4MB flash image
Date: Thu, 27 Jul 2023 21:45:13 +0000
Message-ID: <244346.rc1276850192@nixpkgs.nixlore.dev>
In-Reply-To: <244346.rc1276579024@nixpkgs.nixlore.dev>
References: <244346@nixpkgs.nixlore.dev> <244346.rc1276579024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244346#discussion_r1276850192
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -100,6 +104,6 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
>      homepage = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF";
>      license = lib.licenses.bsd2;
>      inherit (edk2.meta) platforms;
> -    maintainers = [ lib.maintainers.raitobezarius ];
> +    maintainers = [ lib.maintainers.adamcstephens lib.maintainers.raitobezarius ];

After formatting, maybe we can bless a linter too :) These changes made.
