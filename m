From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 0.14.0 -> 1.32.1
Date: Sun, 31 Oct 2021 20:13:04 +0000
Message-ID: <143693.rc739870503@nixpkgs.nixlore.dev>
In-Reply-To: <143693.patch.33c991cf656b@nixpkgs.nixlore.dev>
References: <143693@nixpkgs.nixlore.dev> <143693.patch.33c991cf656b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143693#discussion_r739870503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -1,76 +1,88 @@
> [...]
> +    gbenchmark
> +    gmock
> +    gtest
> +    nlohmann_json
> +    protobuf
> +  ];
> +
> +  nativeBuildInputs = [

native usually goes before buildInputs.
