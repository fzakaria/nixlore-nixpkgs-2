From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: allow custom package
Date: Fri, 06 Oct 2023 13:58:34 +0000
Message-ID: <259228.rc1348759327@nixpkgs.nixlore.dev>
In-Reply-To: <259228.patch.7094f1ec0ee8@nixpkgs.nixlore.dev>
References: <259228@nixpkgs.nixlore.dev> <259228.patch.7094f1ec0ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259228#discussion_r1348759327
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -53,6 +53,15 @@ in
>          '';
>        };
>  
> +      package = lib.mkOption {

`mkPackageOptionMD` can be used to simplify this
