From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Init at 8.1.1
Date: Mon, 20 Dec 2021 14:13:16 +0000
Message-ID: <147411.rc772396672@nixpkgs.nixlore.dev>
In-Reply-To: <147411.rc772396360@nixpkgs.nixlore.dev>
References: <147411@nixpkgs.nixlore.dev> <147411.rc772396360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147411#discussion_r772396672
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -357,7 +357,7 @@ in
>    pgmanage = handleTest ./pgmanage.nix {};
>    php = handleTest ./php {};
>    php74 = handleTest ./php { php = pkgs.php74; };
> -  php80 = handleTest ./php { php = pkgs.php80; };

Why ? Are you sure it's necessary?
