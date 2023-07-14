From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaac: init at 1.0-beta182
Date: Fri, 14 Jul 2023 03:59:43 +0000
Message-ID: <242764.rc1263265316@nixpkgs.nixlore.dev>
In-Reply-To: <242764.rc1263061189@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev> <242764.rc1263061189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764#discussion_r1263265316
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/yaac/default.nix b/pkgs/applications/radio/yaac/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.0-beta181";
> +  pname = "yaac";
> +
> +  src = fetchzip {
> +    url = "https://www.ka2ddo.org/ka2ddo/YAAC.zip";

Rebuilt locally on my radio station, works as expected built from source. However the build takes a long time, and I'm pretty sure there's something to optimize here now. Will take another look tomorrow.
