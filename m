From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaac: init at 1.0-beta182
Date: Thu, 13 Jul 2023 21:15:32 +0000
Message-ID: <242764.rc1263061189@nixpkgs.nixlore.dev>
In-Reply-To: <242764.patch.fdcf01569371@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev> <242764.patch.fdcf01569371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764#discussion_r1263061189
X-GitHub-Login: SuperSandro2000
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

Do we have a versioned download available? otherwise please upload it to web.archive.org
