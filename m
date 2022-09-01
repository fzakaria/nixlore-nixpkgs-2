From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atmos: init at 1.4.28
Date: Thu, 01 Sep 2022 11:03:09 +0000
Message-ID: <189186.rc960510812@nixpkgs.nixlore.dev>
In-Reply-To: <189186.patch.9121f5b0f6be@nixpkgs.nixlore.dev>
References: <189186@nixpkgs.nixlore.dev> <189186.patch.9121f5b0f6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189186#discussion_r960510812
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atmos/default.nix b/pkgs/applications/networking/cluster/atmos/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "sha256-AqW//+x1tKzm5dJirXCLFuDBTk3dHHw7c6vwsVsI37U";
> +  };
> +
> +  vendorSha256 = "sha256-bepv8Ns8vcpLpmO7fsRgGijB9B6kQ5HhxUhIuEpGtOY=";
> +
> +  ldflags = [ "-X 'github.com/cloudposse/atmos/cmd.Version=${version}'" ];
> +
> +  doCheck = false;

Doesn't include any tests? If it does please specify why you have to disable it
