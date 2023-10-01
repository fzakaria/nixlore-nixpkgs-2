From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 09:48:40 +0000
Message-ID: <255688.rc1342108884@nixpkgs.nixlore.dev>
In-Reply-To: <255688.patch.70f36277f975@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.patch.70f36277f975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1342108884
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yunfaavatar/package.nix b/pkgs/by-name/yu/yunfaavatar/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-JbolO1I4K9+RBFJ/U611En4Rx5cG2+z1IcxYEeiaq6Q=";
> +  };
> +
> +  outputs = ["out" "man"];
> +
> +  strictDeps = true;
> +  buildInputs = [bash imagemagick];
> +  nativeBuildInputs = [makeWrapper];

What are you expecting this to do?
