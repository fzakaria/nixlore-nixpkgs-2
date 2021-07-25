From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Sun, 25 Jul 2021 11:30:29 +0000
Message-ID: <130847.rc676131020@nixpkgs.nixlore.dev>
In-Reply-To: <130847.rc674436488@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev> <130847.rc674436488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#discussion_r676131020
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/qmk-udev-rules/default.nix b/pkgs/os-specific/linux/qmk-udev-rules/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "08d2ri9g6lky3ixd5h0scm95hgc52lcjr3vcnmpdxn780q9ygmkm";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    runHook postBuild
> +  '';
> +

Great idea, thank you!
