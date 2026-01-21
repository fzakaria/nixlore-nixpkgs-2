From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Wed, 21 Jan 2026 15:50:38 +0000
Message-ID: <171666.rc2713195232@nixpkgs.nixlore.dev>
In-Reply-To: <171666.patch.772becb11f41@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev> <171666.patch.772becb11f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#discussion_r2713195232
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rabbitmq-c/default.nix b/pkgs/development/libraries/rabbitmq-c/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-4tSZ+eaLZAkSmFsGnIrRXNvn3xA/4sTKyYZ3hPUMcd0=";
>    };
>  
> +  outputs = [ "out" "dev" ];

Already done in branch `master`.
