From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 4.6.2 -> 5.0.3
Date: Fri, 03 Dec 2021 18:59:29 +0000
Message-ID: <144266.rc762174967@nixpkgs.nixlore.dev>
In-Reply-To: <144266.rc762166017@nixpkgs.nixlore.dev>
References: <144266@nixpkgs.nixlore.dev> <144266.rc762166017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144266#discussion_r762174967
X-GitHub-Login: liff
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

Added.
