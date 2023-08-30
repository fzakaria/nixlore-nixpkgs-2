From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Wed, 30 Aug 2023 14:04:02 +0000
Message-ID: <252244.rc1310337250@nixpkgs.nixlore.dev>
In-Reply-To: <252244.patch.685ad962ca44@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.patch.685ad962ca44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1310337250
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -299,6 +303,8 @@ mkDerivation (finalAttrs: (lib.optionalAttrs withNativeCompilation {
>      GSS
>      ImageCaptureCore
>      ImageIO
> +  ] ++ lib.optionals withUniformTypeIdentifiers [

```suggestion
```

Please just add this dep to the rest of the macport deps.
