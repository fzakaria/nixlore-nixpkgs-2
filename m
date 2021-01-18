From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.11.0 -> 4.12.4
Date: Mon, 18 Jan 2021 12:09:20 +0000
Message-ID: <95002.rc559522159@nixpkgs.nixlore.dev>
In-Reply-To: <95002.patch.0ca7065ca7ba@nixpkgs.nixlore.dev>
References: <95002@nixpkgs.nixlore.dev> <95002.patch.0ca7065ca7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95002#discussion_r559522159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -1,44 +1,45 @@
> [...]
> -  buildInputs = [ qtbase qtscript qtquickcontrols qtdeclarative ] ++
> -    optionals withClangPlugins [ llvmPackages_8.libclang
> -                                 clang_qt_vendor
> -                                 llvmPackages_8.llvm ];
> +  buildInputs = [ qtbase qtscript qtquickcontrols qtdeclarative ] ++
> +    optionals withClangPlugins [ llvmPackages_10.libclang
> +                                 clang_qt_vendor
> +                                 llvmPackages_10.llvm ];

```suggestion
    optionals withClangPlugins [ llvmPackages_10.libclang clang_qt_vendor llvmPackages_10.llvm ];
```
