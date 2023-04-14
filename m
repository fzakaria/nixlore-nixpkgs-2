From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqhammer: split and bump
Date: Fri, 14 Apr 2023 15:51:29 +0000
Message-ID: <226161.rc1167006298@nixpkgs.nixlore.dev>
In-Reply-To: <226161.patch.f4e63991ac08@nixpkgs.nixlore.dev>
References: <226161@nixpkgs.nixlore.dev> <226161.patch.f4e63991ac08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226161#discussion_r1167006298
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqhammer/default.nix b/pkgs/development/coq-modules/coqhammer/default.nix
> @@ -1,66 +1,32 @@
> [...]
> +  buildInputs = [
> +    coqhammer-tactics
> +  ];
>  
> -  mlPlugin = true;
> +  propagatedBuildInputs = [
> +    coqhammer-tactics
> +  ];

Note that usually one doesn't repeat `propagatedBuildInputs` in `buildInputs`.
