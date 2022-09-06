From: "nitrocode" <nitrocode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atmos: init at 1.4.28
Date: Tue, 06 Sep 2022 19:28:31 +0000
Message-ID: <189186.rc964093443@nixpkgs.nixlore.dev>
In-Reply-To: <189186.rc960510318@nixpkgs.nixlore.dev>
References: <189186@nixpkgs.nixlore.dev> <189186.rc960510318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189186#discussion_r964093443
X-GitHub-Login: nitrocode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atmos/default.nix b/pkgs/applications/networking/cluster/atmos/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorSha256 = "sha256-bepv8Ns8vcpLpmO7fsRgGijB9B6kQ5HhxUhIuEpGtOY=";
> +
> +  ldflags = [ "-X 'github.com/cloudposse/atmos/cmd.Version=${version}'" ];
> +
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''

Ok, I will leave this as-is then.
