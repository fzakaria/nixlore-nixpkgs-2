From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svu: init at 1.10.2
Date: Tue, 28 Mar 2023 13:29:32 +0000
Message-ID: <223393.rc1150615526@nixpkgs.nixlore.dev>
In-Reply-To: <223393.rc1149579051@nixpkgs.nixlore.dev>
References: <223393@nixpkgs.nixlore.dev> <223393.rc1149579051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223393#discussion_r1150615526
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/svu/default.nix b/pkgs/tools/misc/svu/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "37AT+ygN7u3KfFqr26M9c7aTt15z8m4PBrSd+G5mJcE=";
> +  };
> +
> +  vendorHash = "sha256-+e1oL08KvBSNaRepGR2SBBrEDJaGxl5V9rOBysGEfQs=";
> +
> +  ldflags =
> +    [ "-s" "-w" "-X main.version=${version}" "-X main.builtBy=nixpkgs" ];
> +

> does it have git though?

It does only if you add it
