From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djhtml: init at 3.0.5
Date: Wed, 15 Mar 2023 13:21:55 +0000
Message-ID: <221007.rc1137058875@nixpkgs.nixlore.dev>
In-Reply-To: <221007.rc1134510848@nixpkgs.nixlore.dev>
References: <221007@nixpkgs.nixlore.dev> <221007.rc1134510848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221007#discussion_r1137058875
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djhtml/default.nix b/pkgs/development/python-modules/djhtml/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "djhtml";
> +  version = "3.0.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-84/U59V1U4snkcXKorVMU5etwI+PjSZYU+Ha+oojmuk=";
> +  };
> +

It is not really a module that would imported into python code, it's more like black and gives a script to format files
