From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinfra: init at 1.7
Date: Tue, 15 Mar 2022 13:05:25 +0000
Message-ID: <164252.rc826948783@nixpkgs.nixlore.dev>
In-Reply-To: <164252.patch.01bba26c1eee@nixpkgs.nixlore.dev>
References: <164252@nixpkgs.nixlore.dev> <164252.patch.01bba26c1eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164252#discussion_r826948783
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pythonImportsCheck = [
> +    "pyinfra"
> +  ];
> +
> +  meta = with lib; {
> +    description = "pyinfra automates/provisions/manages/deploys infrastructure";
> +    longDescription = ''
> +      pyinfra automates/provisions/manages/deploys infrastructure. It can be used for ad-hoc command execution, service deployment, configuration management and more.

Break long line, column 80 limit.
