From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 25 Oct 2023 14:41:18 +0000
Message-ID: <231951.rc1371888170@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1371765044@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1371765044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1371888170
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -297,6 +297,19 @@ rec {
>      platform = {};
>    };
>  
> +  #
> +  # UEFI
> +  #
> +
> +  # FIXME: this system double data may be disputed.

The main thing they are for is Nix knowing what derivations can build where, but I don't think anyone has proposed *running Nix itself on UEFI* :joy: so that is non-issue for now.
