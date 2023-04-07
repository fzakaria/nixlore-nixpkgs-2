From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcl: explicit update script + makeWrapper
Date: Fri, 07 Apr 2023 22:24:27 +0000
Message-ID: <223317.rc1160999195@nixpkgs.nixlore.dev>
In-Reply-To: <223317.rc1160965034@nixpkgs.nixlore.dev>
References: <223317@nixpkgs.nixlore.dev> <223317.rc1160965034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223317#discussion_r1160999195
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
> @@ -1,38 +1,67 @@
> [...]
>      chmod a+x nix-tools/*
>  
>      hostname
> +
> +    runHook postConfigure
>    '';
> +
> +  buildInputs = [ jre ant jdk jre ];

I think it's too late for this PR

That can be solved in a follow up PR
