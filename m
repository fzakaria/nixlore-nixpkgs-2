From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: init at unstable-2021-07-30
Date: Thu, 29 Jul 2021 14:27:43 +0000
Message-ID: <131708.rc679203610@nixpkgs.nixlore.dev>
In-Reply-To: <131708.rc678260971@nixpkgs.nixlore.dev>
References: <131708@nixpkgs.nixlore.dev> <131708.rc678260971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131708#discussion_r679203610
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Compiler for the C3 language";
> +    homepage = "https://github.com/c3lang/c3c";
> +    license = licenses.lgpl3Only;
> +    maintainers = with maintainers; [ luc65r ];
> +    platforms = platforms.all;

> I am doing all my dev on Intel Darwin if that helps.

That should mean it will work 

@luc65r don't apply the platforms part of the patch
