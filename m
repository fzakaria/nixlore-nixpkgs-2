From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add automatic nilfs2 detection
Date: Thu, 06 Oct 2022 16:18:04 +0000
Message-ID: <193773.rc989248010@nixpkgs.nixlore.dev>
In-Reply-To: <193773.rc988494462@nixpkgs.nixlore.dev>
References: <193773@nixpkgs.nixlore.dev> <193773.rc988494462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193773#discussion_r989248010
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/nilfs2.nix b/nixos/modules/tasks/filesystems/nilfs2.nix
> @@ -0,0 +1,57 @@
> [...]
> +    };
> +
> +  };
> +
> +  options = {
> +    boot.nilfs2 = {
> +      cleanerd_conf = mkOption {
> +        type = types.lines;

it's using attributes now, way better :+1:
