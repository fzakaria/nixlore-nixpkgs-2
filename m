From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 0.14.0 -> 1.32.1
Date: Tue, 02 Nov 2021 10:14:31 +0000
Message-ID: <143693.rc740911021@nixpkgs.nixlore.dev>
In-Reply-To: <143693.rc740888255@nixpkgs.nixlore.dev>
References: <143693@nixpkgs.nixlore.dev> <143693.rc740888255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143693#discussion_r740911021
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -1,76 +1,81 @@
> [...]
> +    grpc
> +    gbenchmark
> +    gtest
> +    nlohmann_json
> +    protobuf
> +  ];
> +
> +  ninjaFlags = [ "-v" ];

No, but I can remove it.
