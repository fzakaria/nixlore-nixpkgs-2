From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girouette: init at 0.7.4
Date: Mon, 02 Oct 2023 02:58:35 +0000
Message-ID: <258411.rc1342248632@nixpkgs.nixlore.dev>
In-Reply-To: <258411.rc1342210246@nixpkgs.nixlore.dev>
References: <258411@nixpkgs.nixlore.dev> <258411.rc1342210246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258411#discussion_r1342248632
X-GitHub-Login: cafkafk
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

They'll migrate them automatically anyways for what it's worth
