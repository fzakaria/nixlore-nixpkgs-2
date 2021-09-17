From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvise: use /bin.bash from nix store
Date: Fri, 17 Sep 2021 18:34:41 +0000
Message-ID: <138039.rc711271307@nixpkgs.nixlore.dev>
In-Reply-To: <138039.rc711215071@nixpkgs.nixlore.dev>
References: <138039@nixpkgs.nixlore.dev> <138039.rc711215071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138039#discussion_r711271307
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cvise/default.nix b/pkgs/development/tools/misc/cvise/default.nix
> @@ -20,10 +20,16 @@ buildPythonApplication rec {
>    ];
>  
>    nativeBuildInputs = [ cmake flex llvm.dev ];
> -  buildInputs = [ libclang llvm llvm.dev unifdef ];
> +  buildInputs = [ bash libclang llvm llvm.dev unifdef ];

I don't think its needed but I guess its fine to have it in there
