From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tubes: init at 0.2.0
Date: Sat, 07 Aug 2021 01:43:03 +0000
Message-ID: <132944.rc684567232@nixpkgs.nixlore.dev>
In-Reply-To: <132944.patch.6b44ecc27612@nixpkgs.nixlore.dev>
References: <132944@nixpkgs.nixlore.dev> <132944.patch.6b44ecc27612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132944#discussion_r684567232
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tubes/default.nix b/pkgs/development/python-modules/tubes/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  checkPhase = ''
> +    trial tubes
> +  '';
> +
> +  meta = with lib; {
> +    description = "a data-processing and flow-control engine for event-driven programs";
> +    homepage    = "https://github.com/twisted/tubes";
> +    license     = licenses.mit;

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
