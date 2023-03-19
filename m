From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djhtml: init at 3.0.5
Date: Sun, 19 Mar 2023 11:09:14 +0000
Message-ID: <221007.rc1141333800@nixpkgs.nixlore.dev>
In-Reply-To: <221007@nixpkgs.nixlore.dev>
References: <221007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221007#discussion_r1141333800
X-GitHub-Login: fabaff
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

There is a [test suite](https://github.com/rtts/djhtml/tree/main/tests). We should run the tests. It could require to get the source from GitHub (`fetchFromGitHub`) instead of PyPI.
