From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girouette: init at 0.7.4
Date: Mon, 02 Oct 2023 10:32:08 +0000
Message-ID: <258411.rc1342524670@nixpkgs.nixlore.dev>
In-Reply-To: <258411.rc1342210246@nixpkgs.nixlore.dev>
References: <258411@nixpkgs.nixlore.dev> <258411.rc1342210246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258411#discussion_r1342524670
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42304,4 +42304,6 @@ with pkgs;
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
>    code-maat = callPackage ../development/tools/code-maat {};
> +
> +  girouette = callPackage ../applications/misc/girouette { };

oh, wasn't aware of the new structure  
I've moved it there
