From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: 0.3.4 -> 0.4.2
Date: Wed, 25 May 2022 22:17:44 +0000
Message-ID: <174013.rc882158175@nixpkgs.nixlore.dev>
In-Reply-To: <174013.patch.09c911a42a35@nixpkgs.nixlore.dev>
References: <174013@nixpkgs.nixlore.dev> <174013.patch.09c911a42a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174013#discussion_r882158175
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,25 +1,27 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ installShellFiles makeWrapper ];
>  
> -  vendorSha256 = "sha256-Z4+qwoX04VnLsUIYRfOowFLgcaA9w8oGRl77jzFigIc=";
> +  vendorSha256 = "sha256-91Ex3RPWxOHyZcR3Bo+bRdDAFw2mEGiC/uNKjdX2kuw=";
> +
> +  doCheck = false;

Deactivated tests for now as they do not work on Nix build at the moment. See https://github.com/abiosoft/colima/issues/304 for the discussion.
