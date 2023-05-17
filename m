From: "daniyalsuri6" <daniyalsuri6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okta-aws-cli: init at version 1.0.1
Date: Wed, 17 May 2023 17:51:11 +0000
Message-ID: <232097.rc1196873411@nixpkgs.nixlore.dev>
In-Reply-To: <232097.rc1196847453@nixpkgs.nixlore.dev>
References: <232097@nixpkgs.nixlore.dev> <232097.rc1196847453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232097#discussion_r1196873411
X-GitHub-Login: daniyalsuri6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/okta-aws-cli/default.nix b/pkgs/tools/admin/okta-aws-cli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo   = "okta-aws-cli";
> +    rev    = "v${version}";
> +    sha256 = "1qlc04fydcqnifbhrzdw63wq3ndzsyzp4s1bdvfhvizbhdi03mpp";
> +  };
> +
> +  vendorSha256 = "1gzaadpf9zrci7yv88f434mvc7gralb7dj6wl6r4vsv3qk291680";
> +
> +  doCheck = false;

removed it
