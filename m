From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptimed nixos/uptimed: switch to /var/lib/ and fix perms
Date: Thu, 29 Jul 2021 19:33:26 +0000
Message-ID: <131020.rc679432085@nixpkgs.nixlore.dev>
In-Reply-To: <131020.rc676145635@nixpkgs.nixlore.dev>
References: <131020@nixpkgs.nixlore.dev> <131020.rc676145635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131020#discussion_r679432085
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uptimed/default.nix b/pkgs/tools/system/uptimed/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook ];
>    patches = [ ./no-var-spool-install.patch ];
>  
> +  postPatch = ''

added release notes
