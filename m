From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Fri, 09 Jun 2023 07:26:17 +0000
Message-ID: <236389.rc1223944115@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1221394970@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1221394970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1223944115
X-GitHub-Login: tjni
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

I also hope it's possible to separate properties like host port, memory, and others from the cached builder. I'm invested in this too so that I can use my Mac to test or review Linux packages and can spend some time on it too, but only if you desire it.
