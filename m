From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptimed nixos/uptimed: switch to /var/lib/ and fix perms
Date: Sun, 25 Jul 2021 13:19:55 +0000
Message-ID: <131020.rc676145635@nixpkgs.nixlore.dev>
In-Reply-To: <131020.patch.bd8eeec9c0e8@nixpkgs.nixlore.dev>
References: <131020@nixpkgs.nixlore.dev> <131020.patch.bd8eeec9c0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131020#discussion_r676145635
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uptimed/default.nix b/pkgs/tools/system/uptimed/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook ];
>    patches = [ ./no-var-spool-install.patch ];
>  
> +  postPatch = ''

Does this require release notes?
