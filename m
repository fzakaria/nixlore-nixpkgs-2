From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Init at 8.1.1
Date: Mon, 20 Dec 2021 14:15:20 +0000
Message-ID: <147411.rc772398164@nixpkgs.nixlore.dev>
In-Reply-To: <147411.rc772396360@nixpkgs.nixlore.dev>
References: <147411@nixpkgs.nixlore.dev> <147411.rc772396360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147411#discussion_r772398164
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -357,7 +357,7 @@ in
>    pgmanage = handleTest ./pgmanage.nix {};
>    php = handleTest ./php {};
>    php74 = handleTest ./php { php = pkgs.php74; };
> -  php80 = handleTest ./php { php = pkgs.php80; };

Because php80 is still supported and is the default version of PHP. Those tests are run as part of the channel update tests.
