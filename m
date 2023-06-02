From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbovnc: 3.0.1 -> 3.0.3
Date: Fri, 02 Jun 2023 14:46:32 +0000
Message-ID: <235599.rc1214474781@nixpkgs.nixlore.dev>
In-Reply-To: <235599.patch.e470bc2b4832@nixpkgs.nixlore.dev>
References: <235599@nixpkgs.nixlore.dev> <235599.patch.e470bc2b4832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235599#discussion_r1214474781
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
> @@ -17,6 +17,7 @@
>  , openssl
>  , pam
>  , perl
> +, pkgconfig

Is this `pkg-config`?
