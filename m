From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Thu, 30 Mar 2023 13:08:31 +0000
Message-ID: <223271.rc1153240022@nixpkgs.nixlore.dev>
In-Reply-To: <223271.patch.12d74ff0275e@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev> <223271.patch.12d74ff0275e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#discussion_r1153240022
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qttools.nix b/pkgs/development/libraries/qt-6/modules/qttools.nix
> @@ -3,12 +3,17 @@
> [...]
>  }:
>  
>  qtModule {
>    pname = "qttools";
> +  buildInputs = [
> +    llvmPackages.libclang
> +    llvmPackages.llvm
> +  ];

What are these used for?
