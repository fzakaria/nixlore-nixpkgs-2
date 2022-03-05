From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 1.5 -> 2.0.2
Date: Sat, 05 Mar 2022 12:06:59 +0000
Message-ID: <158706.rc820090101@nixpkgs.nixlore.dev>
In-Reply-To: <158706.patch.640223160761@nixpkgs.nixlore.dev>
References: <158706@nixpkgs.nixlore.dev> <158706.patch.640223160761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158706#discussion_r820090101
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -1,76 +1,90 @@
>  { lib
>  , stdenv
>  , fetchFromGitLab
> +, fetchpatch
> +, appstream-glib
> +, cmake

```suggestion
```
