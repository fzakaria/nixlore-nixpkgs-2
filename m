From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wibo: init at 0.2.0
Date: Tue, 12 Jul 2022 08:24:36 +0000
Message-ID: <180312.rc918690442@nixpkgs.nixlore.dev>
In-Reply-To: <180312.rc916379559@nixpkgs.nixlore.dev>
References: <180312@nixpkgs.nixlore.dev> <180312.rc916379559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180312#discussion_r918690442
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wibo/default.nix b/pkgs/applications/emulators/wibo/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = with lib; {
> +    description = "quick-and-dirty wrapper to run 32-bit windows EXEs on linux";

Fixed.
