From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsls: init at 0.11.0
Date: Fri, 20 May 2022 21:38:39 +0000
Message-ID: <173743.rc878559713@nixpkgs.nixlore.dev>
In-Reply-To: <173743.rc878010951@nixpkgs.nixlore.dev>
References: <173743@nixpkgs.nixlore.dev> <173743.rc878010951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173743#discussion_r878559713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awsls/default.nix b/pkgs/tools/admin/awsls/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-iy9tohmVUtNXYVfe6pZ+pbbLlcK6Fu1GgzTWMD+3xP0=";
> +  };
> +
> +  vendorSha256 = "sha256-ZyMO+KCqoePF6MqHFt8X4tZR4nBhuSPgJDrX+emM6jc=";
> +
> +  ldflags = [ "-s" "-w" "-X github.com/jckuester/awsls/internal.version=${version}" "-X github.com/jckuester/awsls/internal.commit=${src.rev}" "-X github.com/jckuester/awsls/internal.date=unknown" ];

IDK, t is short and used in other places
