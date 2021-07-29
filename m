From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: init at 1.3.1
Date: Thu, 29 Jul 2021 08:05:30 +0000
Message-ID: <131736.rc678921428@nixpkgs.nixlore.dev>
In-Reply-To: <131736.patch.c925232e679c@nixpkgs.nixlore.dev>
References: <131736@nixpkgs.nixlore.dev> <131736.patch.c925232e679c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131736#discussion_r678921428
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lemon-graph/default.nix b/pkgs/development/libraries/lemon-graph/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://lemon.cs.elte.hu/trac/lemon";
> +    description = "efficient library for combinatorial optimization tasks on graphs and networks";

```suggestion
    description = "Efficient library for combinatorial optimization tasks on graphs and networks";
```
