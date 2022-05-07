From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 18:45:39 +0000
Message-ID: <171959.rc867382584@nixpkgs.nixlore.dev>
In-Reply-To: <171959.rc867378191@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.rc867378191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867382584
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -146,7 +154,8 @@ stdenv.mkDerivation rec {
>      crc32c
>      curl
>      google-cloud-cpp
> -  ];
> +    nlohmann_json
> +  ] ++ lib.optionals enableCuda [ cudaPackages.cudatoolkit ];

Done.
