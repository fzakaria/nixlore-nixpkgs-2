From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JabRef: build from source
Date: Thu, 03 Mar 2022 18:16:22 +0000
Message-ID: <162593.rc818938616@nixpkgs.nixlore.dev>
In-Reply-To: <162593.patch.2df7e1869949@nixpkgs.nixlore.dev>
References: <162593@nixpkgs.nixlore.dev> <162593.patch.2df7e1869949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162593#discussion_r818938616
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -5,7 +5,7 @@
>  , makeDesktopItem
>  , copyDesktopItems
>  , unzip
> -, xdg_utils
> +, xdg_utils ? null

```suggestion
, xdg-utils
```

`? null' shouldn't be used and xdg_utils is an alias to xdg-utils
