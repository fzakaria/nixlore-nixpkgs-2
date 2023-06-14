From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Wed, 14 Jun 2023 09:53:25 +0000
Message-ID: <236389.rc1229335491@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1221394970@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1221394970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1229335491
X-GitHub-Login: roberth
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

Oh actually we might change it again to use package name syntax instead of general identifier syntax: `linux-builder`. Awkward but useful? Maybe we should just give it a version at some point.
