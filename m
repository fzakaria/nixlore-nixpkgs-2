From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: init at unstable-2023-04-07
Date: Fri, 07 Apr 2023 21:15:28 +0000
Message-ID: <210667.rc1160968512@nixpkgs.nixlore.dev>
In-Reply-To: <210667.patch.d0242fd7fe1a@nixpkgs.nixlore.dev>
References: <210667@nixpkgs.nixlore.dev> <210667.patch.d0242fd7fe1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210667#discussion_r1160968512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/discordo/default.nix b/pkgs/applications/networking/discordo/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = pname;
> +    rev = "f8c58057945b1ded2f78dc0956ea25aa281a0b31";
> +    hash = "sha256-FUSPQK4rB0J89s+I7yhF8SQ/Q9uygQSCF9o6ltYxOk4=";
> +  };
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };

passthru is usually put right before meta
