From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 25 Oct 2023 14:59:08 +0000
Message-ID: <231951.rc1371916419@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1371765044@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1371765044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1371916419
X-GitHub-Login: RaitoBezarius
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

@Ericson2314 I personally did propose running Nix on UEFI and would put the work to tvix on Windows and there's a Simple Filesystem abstraction yes. There's many blockers but it's goal for me for stage0-uefi.
