From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.opentelemetry: Init at 1.0.1
Date: Fri, 30 Sep 2022 14:46:37 +0000
Message-ID: <193160.rc984673439@nixpkgs.nixlore.dev>
In-Reply-To: <193160.patch.3250c010deb5@nixpkgs.nixlore.dev>
References: <193160@nixpkgs.nixlore.dev> <193160.patch.3250c010deb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193160#discussion_r984673439
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opentelemetry-cpp/default.nix b/pkgs/development/libraries/opentelemetry-cpp/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-DCMAKE_POSITION_INDEPENDENT_CODE=ON"
> +    "-DWITH_OTLP=ON"
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ];
> +
> +  meta = {
> +    description = "The OpenTelemetry C++ Client";
> +    license = lib.licenses.asl20;

[docs say](https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages) "Maintainers must be set". Since `all` isn't a thing anymore, we can't just use that. Idk if setting it to `[]` counts as set.
