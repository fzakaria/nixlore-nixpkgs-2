From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Tue, 11 Apr 2023 06:53:35 +0000
Message-ID: <225274.rc1162373853@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161961496@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161961496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1162373853
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +      ln -s $out/lib $out/lib64
> +    ''}
> +  '';
> +in
> +{
> +  options.services.pufferpanel = {
> +    enable = lib.mkEnableOption (lib.mdDoc ''
> +      PufferPanel game management server.

Done, changed that to `lib.mkOption`.
