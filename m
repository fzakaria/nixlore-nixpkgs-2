From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qwt: 6.1 -> 6.2
Date: Sat, 26 Mar 2022 13:16:22 +0000
Message-ID: <165335.rc835764037@nixpkgs.nixlore.dev>
In-Reply-To: <165335.patch.f405c5987407@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev> <165335.patch.f405c5987407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335#discussion_r835764037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/opl3bankeditor/common.nix b/pkgs/tools/audio/opl3bankeditor/common.nix
> @@ -9,7 +9,7 @@
>  , pkg-config
>  , qttools
>  , qtbase
> -, qwt
> +, libsForQt5

```suggestion
, qwt_6
```
same as caneda
