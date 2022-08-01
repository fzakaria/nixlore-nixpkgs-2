From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Mon, 01 Aug 2022 21:48:23 +0000
Message-ID: <184586.rc934945109@nixpkgs.nixlore.dev>
In-Reply-To: <184586@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r934945109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/sftpgo.nix b/nixos/tests/web-apps/sftpgo.nix
> @@ -0,0 +1,376 @@
> [...]
> +        let
> +          commonAttrs = {
> +            isNormalUser = true;
> +            openssh.authorizedKeys.keys = [ snakeOilPublicKey ];
> +          };
> +        in {
> +          # SFTPGo admin user
> +          admin = recursiveUpdate commonAttrs {

This could be safely swapped with ``//``
