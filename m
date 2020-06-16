From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtual-ans: init at 3.0.2c
Date: Tue, 16 Jun 2020 19:03:43 +0000
Message-ID: <90624.rc441078108@nixpkgs.nixlore.dev>
In-Reply-To: <90624.rc441026505@nixpkgs.nixlore.dev>
References: <90624@nixpkgs.nixlore.dev> <90624.rc441026505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90624#discussion_r441078108
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/virtual-ans/default.nix b/pkgs/applications/audio/virtual-ans/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, autoPatchelfHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "virtual-ans-${version}";
> +  version = "3.0.2c";
> +
> +  src = fetchurl {

> I'm struggling to understand were fetchzip puts the output.

... dumps it all in the build's working directory, apparently ...
