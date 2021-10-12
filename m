From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] aws-sdk-cpp: 1.8.130 -> 1.9.119, init new dependency packages
Date: Tue, 12 Oct 2021 19:05:57 +0000
Message-ID: <141014.rc727415346@nixpkgs.nixlore.dev>
In-Reply-To: <141014.rc727398181@nixpkgs.nixlore.dev>
References: <141014@nixpkgs.nixlore.dev> <141014.rc727398181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141014#discussion_r727415346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-c-mqtt/default.nix b/pkgs/development/libraries/aws-c-mqtt/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ];
> +
> +  meta = with lib; {
> +    description = "C99 implementation of the MQTT 3.1.1 specification";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;

I would prefer if you would add a clickable URL that you can open straight from a PR.
