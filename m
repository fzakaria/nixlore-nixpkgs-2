From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinyin-tool: init at 0.1.3
Date: Sat, 07 Aug 2021 01:36:37 +0000
Message-ID: <132951.rc684566561@nixpkgs.nixlore.dev>
In-Reply-To: <132951.patch.79282b5a99c9@nixpkgs.nixlore.dev>
References: <132951@nixpkgs.nixlore.dev> <132951.patch.79282b5a99c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132951#discussion_r684566561
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8077,6 +8077,8 @@ in
>  
>    pixiewps = callPackage ../tools/networking/pixiewps {};
>  
> +  pinyin-tool = callPackage ../tools/text/pinyin-tool {};

```suggestion
  pinyin-tool = callPackage ../tools/text/pinyin-tool {
      inherit (darwin.apple_sdk.frameworks) Security;
  };
```
