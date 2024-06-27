From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Thu, 27 Jun 2024 21:27:09 +0000
Message-ID: <221608.rc1657834994@nixpkgs.nixlore.dev>
In-Reply-To: <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev> <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#discussion_r1657834994
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -444,6 +444,105 @@ rec {
>      else
>        [];
>  
> +  /* Recursively collect values produced by function `f` that verify a given

Please change the format to commonmark. This PR is open for so long... conventions beeing changed in master branch already.

https://github.com/NixOS/nixpkgs/blob/master/lib/attrsets.nix#L65

```suggestion
  /** Recursively collect values produced by function `f` that verify a given
```
