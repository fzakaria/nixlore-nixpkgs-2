From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: init at 0.1.8
Date: Sun, 22 May 2022 20:35:29 +0000
Message-ID: <173987.rc878922406@nixpkgs.nixlore.dev>
In-Reply-To: <173987.rc878915399@nixpkgs.nixlore.dev>
References: <173987@nixpkgs.nixlore.dev> <173987.rc878915399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173987#discussion_r878922406
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +
> +  cmakeFlags = [
> +    "-DNOGIT=1"
> +    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"

Shouldn't they be stripped anyway in the fixup phase?
