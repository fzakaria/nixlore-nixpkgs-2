From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: init at 0.1.8
Date: Mon, 23 May 2022 06:10:35 +0000
Message-ID: <173987.rc879055455@nixpkgs.nixlore.dev>
In-Reply-To: <173987.rc879054810@nixpkgs.nixlore.dev>
References: <173987@nixpkgs.nixlore.dev> <173987.rc879054810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173987#discussion_r879055455
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +
> +  cmakeFlags = [
> +    "-DNOGIT=1"
> +    "-DCMAKE_BUILD_TYPE=Release"

actually it seems it isn't: https://github.com/ptitSeb/box64/blob/3dec81b9ebe856f3575f7aa68f8a099d8a99fc39/CMakeLists.txt#L78
