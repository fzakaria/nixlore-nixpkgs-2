From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sabnzbd: 3.7.2 -> 4.0.1
Date: Wed, 03 May 2023 11:32:47 +0000
Message-ID: <229573.rc1183567328@nixpkgs.nixlore.dev>
In-Reply-To: <229573.rc1183509240@nixpkgs.nixlore.dev>
References: <229573@nixpkgs.nixlore.dev> <229573.rc1183509240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229573#discussion_r1183567328
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10582,7 +10582,7 @@ self: super: with self; {
>  
>    s3-credentials = callPackage ../development/python-modules/s3-credentials { };
>  
> -  sabyenc3 = callPackage ../development/python-modules/sabyenc3 { };
> +  sabctools = callPackage ../development/python-modules/sabctools { };

As I mentioned above, I'd argue this would be better off as a throw, simply because it's a breaking change because of the rename etc.

Unless you think different?
