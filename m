From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Mon, 12 Jun 2023 13:38:07 +0000
Message-ID: <236389.rc1226682004@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1221394970@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1221394970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1226682004
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -67,9 +67,9 @@ in
>         '';
>      };
>      hostPort = mkOption {
> -      default = 22;
> +      default = 31022;

Yeah, changing the `hostPort` won't invalidate the cached VM build

I also feel like we should keep the default value to 22 if we can to avoid breaking existing configurations
