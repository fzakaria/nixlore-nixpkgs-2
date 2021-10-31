From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 13:29:08 +0000
Message-ID: <142153.rc739811426@nixpkgs.nixlore.dev>
In-Reply-To: <142153.patch.a997abfb2843@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.patch.a997abfb2843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739811426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
> @@ -1,23 +1,43 @@
> [...]
> +  };
> +in
> +
>  buildPythonPackage rec {
>    pname = "mailman";
> -  version = "3.3.4";
> +  version = "3.3.5";
>    disabled = !isPy3k;

Would be nice to switch that to pythonOlder.
