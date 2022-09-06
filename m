From: "nitrocode" <nitrocode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atmos: init at 1.4.28
Date: Tue, 06 Sep 2022 20:33:45 +0000
Message-ID: <189186.rc964142229@nixpkgs.nixlore.dev>
In-Reply-To: <189186.rc964099754@nixpkgs.nixlore.dev>
References: <189186@nixpkgs.nixlore.dev> <189186.rc964099754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189186#discussion_r964142229
X-GitHub-Login: nitrocode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atmos/default.nix b/pkgs/applications/networking/cluster/atmos/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-AqW//+x1tKzm5dJirXCLFuDBTk3dHHw7c6vwsVsI37U";
> +  };
> +
> +  vendorSha256 = "sha256-bepv8Ns8vcpLpmO7fsRgGijB9B6kQ5HhxUhIuEpGtOY=";
> +
> +  ldflags = [ "-X github.com/cloudposse/atmos/cmd.Version=v${version}" ];

This is different than the upstream Makefile but I have added this change

https://github.com/cloudposse/atmos/blob/994003239ba18aca9ac688f511dd0f13228f9529/Makefile#L21
