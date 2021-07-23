From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigcopier: init at 1.0.0
Date: Fri, 23 Jul 2021 17:39:12 +0000
Message-ID: <128921.rc675729908@nixpkgs.nixlore.dev>
In-Reply-To: <128921.rc663429873@nixpkgs.nixlore.dev>
References: <128921@nixpkgs.nixlore.dev> <128921.rc663429873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128921#discussion_r675729908
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigcopier/default.nix b/pkgs/development/tools/apksigcopier/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, python3Packages
> +, installShellFiles
> +, bash
> +, pandoc
> +}:
> +
> +# FIXME: how to "recommend" apksigner like the Debian package?
> +

See #131258
