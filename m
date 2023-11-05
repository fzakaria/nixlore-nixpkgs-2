From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: init at 0.4.1
Date: Sun, 05 Nov 2023 17:31:14 +0000
Message-ID: <251858.rc1382615272@nixpkgs.nixlore.dev>
In-Reply-To: <251858.rc1373402260@nixpkgs.nixlore.dev>
References: <251858@nixpkgs.nixlore.dev> <251858.rc1373402260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251858#discussion_r1382615272
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +          type = "Application";
> +          mimeTypes = [ "x-scheme-handler/devpod" ];
> +        })
> +      ];
> +
> +      postInstall = ''
> +        ln -sf ${cli}/bin/devpod $out/bin/devpod-cli
> +        mv $out/bin/devpod-desktop $out/bin/DevPod

Yes, it is intended, it is consistent with upstream naming
