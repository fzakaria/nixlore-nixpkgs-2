From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: expose mkExtension
Date: Tue, 29 Jun 2021 11:23:48 +0000
Message-ID: <128521.rc660522374@nixpkgs.nixlore.dev>
In-Reply-To: <128521.patch.485d0fc9730a@nixpkgs.nixlore.dev>
References: <128521@nixpkgs.nixlore.dev> <128521.patch.485d0fc9730a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128521#discussion_r660522374
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -59,6 +59,72 @@ lib.makeScope pkgs.newScope (self: with self; {
>      pname = "php-${pname}";
>    });
>  
> +  # Function to build a single php extension based on the php version.

Maybe mention that this function is internal and that it builds extensions shipped as part of the PHP project.

We might even call it `mkBundledExtension` or something.
