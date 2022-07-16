From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: enable static build
Date: Sat, 16 Jul 2022 19:45:05 +0000
Message-ID: <181754.rc922714562@nixpkgs.nixlore.dev>
In-Reply-To: <181754.patch.fa3d1dc94bf6@nixpkgs.nixlore.dev>
References: <181754@nixpkgs.nixlore.dev> <181754.patch.fa3d1dc94bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181754#discussion_r922714562
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -11,6 +11,7 @@
>  , http-parser
>  , libiconv
>  , Security
> +, static ? stdenv.hostPlatform.isStatic

```suggestion
, staticBuild ? stdenv.hostPlatform.isStatic
```

A better name for this variable.
