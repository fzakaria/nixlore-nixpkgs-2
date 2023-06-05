From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: init at 2.23.0
Date: Mon, 05 Jun 2023 10:16:27 +0000
Message-ID: <234506.rc1217853921@nixpkgs.nixlore.dev>
In-Reply-To: <234506.rc1217834575@nixpkgs.nixlore.dev>
References: <234506@nixpkgs.nixlore.dev> <234506.rc1217834575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234506#discussion_r1217853921
X-GitHub-Login: nielsegberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-MR0ju2Nomb3j78Z+1YcJY+jPd40MZpuOTuQJM94AM8A=";
> +
> +  excludedPackages = [ "tools" ];
> +
> +  preBuild = ''
> +    cp -r ${frontend}/dist/* frontend/dist

Yep that works, thanks
