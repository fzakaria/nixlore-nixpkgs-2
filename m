From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Sat, 06 Nov 2021 11:58:41 +0000
Message-ID: <144761.rc744117298@nixpkgs.nixlore.dev>
In-Reply-To: <144761.patch.2128f173641a@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.patch.2128f173641a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r744117298
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-guest-agent/default.nix b/pkgs/tools/virtualization/google-compute-guest-agent/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "GoogleCloudPlatform";
> +    repo = "guest-agent";
> +    rev = version;
> +    sha256 = "sha256-DHpv6RIXV3Rn/8fuGUWS6nzsEqgyY5+zozsundX9ByM=";
> +  };
> +
> +  patches = [ ./0001-oslogin-add-disable-toggle-in-conf-file.patch ];

should be sent upstream and `fetchpatch`'ed from there.
