From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 4.6.2 -> 5.0.3
Date: Fri, 03 Dec 2021 18:43:58 +0000
Message-ID: <144266.rc762166017@nixpkgs.nixlore.dev>
In-Reply-To: <144266.patch.f13b40ab4eec@nixpkgs.nixlore.dev>
References: <144266@nixpkgs.nixlore.dev> <144266.patch.f13b40ab4eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144266#discussion_r762166017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
> @@ -1,105 +1,89 @@
> [...]
> +  };
> +
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchurl srcs.${stdenv.hostPlatform.system};

Please add an or throw unsupported system that evals on other platforms do not end in an syntax error.
