From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percollate: init at 4.0.2
Date: Mon, 21 Aug 2023 20:22:17 +0000
Message-ID: <250471.rc1300607977@nixpkgs.nixlore.dev>
In-Reply-To: <250471.patch.e3f46dfb1f18@nixpkgs.nixlore.dev>
References: <250471@nixpkgs.nixlore.dev> <250471.patch.e3f46dfb1f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250471#discussion_r1300607977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/percollate/default.nix b/pkgs/tools/text/percollate/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-QLbLg/zdDCZsRKgC4vR0OT//JHaapGmX33l7jIqUc1M=";
> +  };
> +
> +  npmDepsHash = "sha256-Hxhgjdiz0zC/UlFXK8vvKZFI963Wi2Wx6iHWegr6f10=";
> +
> +  dontNpmBuild = true;
> +
> +  npmInstallFlags = [ "--omit=dev" ];

Why?
