From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] super-tiny-icons: init at 2022-11-07
Date: Tue, 08 Nov 2022 11:34:26 +0000
Message-ID: <200066.rc1016499618@nixpkgs.nixlore.dev>
In-Reply-To: <200066.patch.b111623c4a56@nixpkgs.nixlore.dev>
References: <200066@nixpkgs.nixlore.dev> <200066.patch.b111623c4a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200066#discussion_r1016499618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/super-tiny-icons/default.nix b/pkgs/data/icons/super-tiny-icons/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "edent";
> +    repo = "SuperTinyIcons";
> +    inherit rev;
> +    sha256 = "670ndAuBrZBr7YOTQm2zHJfpiBC56aPk+ZKMneREEoI=";
> +  };
> +
> +  outputs = [ "out" "doc" ];
> +  phases = [ "installPhase" ];

```suggestion
```
Doing this in packages is forbidden. Please disable other phases if they cause issues.
