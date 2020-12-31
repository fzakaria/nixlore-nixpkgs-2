From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 31 Dec 2020 22:22:53 +0000
Message-ID: <105877.rc550699514@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550699514
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
> @@ -1,43 +1,33 @@
> [...]
> -    inherit (coq.meta) platforms;
> -    inherit (src.meta) homepage;
> -  };
> -
> -  passthru = {
> -    compatibleCoqVersions = stdenv.lib.flip builtins.hasAttr params;
> +    maintainers = [ lib.maintainers.cohencyril ];
> +    license = lib.licenses.lgpl21;

```suggestion
    maintainers = [ maintainers.cohencyril ];
    license = licenses.lgpl21;
```
