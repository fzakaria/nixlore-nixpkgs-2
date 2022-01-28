From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: 0.40.0 -> 0.43.1, opentelemetry-collector-contrib: init at 0.43.0
Date: Fri, 28 Jan 2022 12:25:50 +0000
Message-ID: <157001.rc794460473@nixpkgs.nixlore.dev>
In-Reply-To: <157001.rc794142264@nixpkgs.nixlore.dev>
References: <157001@nixpkgs.nixlore.dev> <157001.rc794142264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157001#discussion_r794460473
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/contrib.nix b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "open-telemetry";
> +    repo = "opentelemetry-collector-contrib";
> +    rev = "v${version}";
> +    sha256 = "sha256-ktzP+ugG2sa0v8B1Zp47o8Bmpxv98zQyFyWf9QfQRoQ=";
> +  };
> +  vendorSha256 = "sha256-E4P2aNE31ATYjvEOnAOsbIRLInfROUc7Gv1eIrjXVZM=";

ah, ok I'll add it back with a note
