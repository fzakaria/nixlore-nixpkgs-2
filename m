From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Tue, 31 Jan 2023 07:54:54 +0000
Message-ID: <200788.rc1091562492@nixpkgs.nixlore.dev>
In-Reply-To: <200788.rc1091326811@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev> <200788.rc1091326811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#discussion_r1091562492
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "vercel";
> +    repo = "turbo";
> +    rev = "v${version}";
> +    sha256 = "YTuEv2S3jNV2o7HJML+P6OMazgwgRhUPnd/zaTWfDWs=";
> +  };
> +
> +  go-turbo = buildGoModule rec {

The rust version has become a gateway of sorts to the go version, if you try to run the go version directly it has an error saying it should be executed from the rust version. I guess this is their transition strategy.
