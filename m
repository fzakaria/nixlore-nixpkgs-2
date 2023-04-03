From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecrypt: init at 4.8
Date: Mon, 03 Apr 2023 07:05:30 +0000
Message-ID: <224383.rc1155556961@nixpkgs.nixlore.dev>
In-Reply-To: <224383.patch.205fa27e47f8@nixpkgs.nixlore.dev>
References: <224383@nixpkgs.nixlore.dev> <224383.patch.205fa27e47f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224383#discussion_r1155556961
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39808,4 +39808,6 @@ with pkgs;
>    zf = callPackage ../tools/misc/zf { };
>  
>    isolate = callPackage ../tools/security/isolate { };
> +
> +  cdecrypt = callPackage ../development/tools/cdecrypt { };

Probably better in the "Games" or the "Development" zone if there is any in `all-packages.nix` than the end of the file.
