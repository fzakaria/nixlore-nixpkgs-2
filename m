From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 1.12.0 -> 2.0.0
Date: Fri, 04 Jun 2021 15:00:24 +0000
Message-ID: <125677.rc645641515@nixpkgs.nixlore.dev>
In-Reply-To: <125677.patch.5bbe01147841@nixpkgs.nixlore.dev>
References: <125677@nixpkgs.nixlore.dev> <125677.patch.5bbe01147841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125677#discussion_r645641515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatbuffers/generic.nix b/pkgs/development/libraries/flatbuffers/generic.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "flatbuffers";
> +    rev = "v${version}";
> +    inherit sha256;
> +  };
> +
> +  preConfigure = lib.optional stdenv.buildPlatform.isDarwin ''

Can we remove the file uncondional?
