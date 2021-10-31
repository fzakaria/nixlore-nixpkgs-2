From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 13:30:16 +0000
Message-ID: <142153.rc739811596@nixpkgs.nixlore.dev>
In-Reply-To: <142153.patch.92b9bd4eb65e@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.patch.92b9bd4eb65e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739811596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/hyperkitty.nix b/pkgs/servers/mail/mailman/hyperkitty.nix
> @@ -3,26 +3,27 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "HyperKitty";
>    # Note: Mailman core must be on the latest version before upgrading HyperKitty.
>    # See: https://gitlab.com/mailman/postorius/-/issues/516#note_544571309
> -  version = "1.3.4";
> +  version = "1.3.5";
>    disabled = !isPy3k;

It would be nice to switch that to pythonOlder.
