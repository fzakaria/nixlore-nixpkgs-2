From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: add GCS feature flag
Date: Sun, 07 Nov 2021 03:53:04 +0000
Message-ID: <144610.rc744198272@nixpkgs.nixlore.dev>
In-Reply-To: <144610.rc744197599@nixpkgs.nixlore.dev>
References: <144610@nixpkgs.nixlore.dev> <144610.rc744197599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144610#discussion_r744198272
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -216,7 +216,7 @@ stdenv.mkDerivation rec {
>      ''
>        runHook preInstallCheck
>  
> -      ctest -L unittest -V \
> +      ctest -L unittest \

Locally the logs are much shorter. Verbosity is unchanged for failures.
